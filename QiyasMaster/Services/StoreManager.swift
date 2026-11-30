import Foundation
import StoreKit
import SwiftUI

@MainActor
final class StoreManager: ObservableObject {
    static let lifetimeProductID = "com.saud.qiyasmaster.lifetime"
    static let freeQuestionsPerTrack = 5

    private let proCacheKey = "qiyas_pro_unlocked_v1"
    private let quduratTrialKey = "qiyas_trial_qudurat_used_v1"
    private let tahsiliTrialKey = "qiyas_trial_tahsili_used_v1"

    @Published private(set) var isProUnlocked: Bool = false
    @Published private(set) var lifetimeProduct: Product?
    @Published private(set) var isLoadingProduct: Bool = false
    @Published private(set) var isPurchasing: Bool = false
    @Published var statusMessage: String?

    @Published private(set) var freeQuduratUsed: Int = 0
    @Published private(set) var freeTahsiliUsed: Int = 0

    private var transactionListenerTask: Task<Void, Never>?

    init() {
        let defaults = UserDefaults.standard
        isProUnlocked = defaults.bool(forKey: proCacheKey)
        freeQuduratUsed = min(Self.freeQuestionsPerTrack, max(0, defaults.integer(forKey: quduratTrialKey)))
        freeTahsiliUsed = min(Self.freeQuestionsPerTrack, max(0, defaults.integer(forKey: tahsiliTrialKey)))

        transactionListenerTask = listenForTransactions()

        Task {
            await checkEntitlements()
            await loadProducts()
        }
    }

    deinit {
        transactionListenerTask?.cancel()
    }

    // MARK: - Free Trial Quota (5 Questions per Track)

    func freeUsedCount(for track: ExamTrack) -> Int {
        switch track {
        case .qudurat: return freeQuduratUsed
        case .tahsili: return freeTahsiliUsed
        }
    }

    func remainingFreeQuestions(for track: ExamTrack) -> Int {
        if isProUnlocked { return Int.max }
        return max(0, Self.freeQuestionsPerTrack - freeUsedCount(for: track))
    }

    func canAccessQuestion(for track: ExamTrack) -> Bool {
        isProUnlocked || remainingFreeQuestions(for: track) > 0
    }

    var hasAnyFreeTrialRemaining: Bool {
        if isProUnlocked { return true }
        return remainingFreeQuestions(for: .qudurat) > 0 || remainingFreeQuestions(for: .tahsili) > 0
    }

    func consumeFreeQuestion(for track: ExamTrack) {
        guard !isProUnlocked else { return }
        let defaults = UserDefaults.standard
        switch track {
        case .qudurat:
            guard freeQuduratUsed < Self.freeQuestionsPerTrack else { return }
            freeQuduratUsed += 1
            defaults.set(freeQuduratUsed, forKey: quduratTrialKey)
        case .tahsili:
            guard freeTahsiliUsed < Self.freeQuestionsPerTrack else { return }
            freeTahsiliUsed += 1
            defaults.set(freeTahsiliUsed, forKey: tahsiliTrialKey)
        }
    }

    // MARK: - StoreKit 2 (One-Time Lifetime Purchase)

    func loadProducts() async {
        guard !isLoadingProduct else { return }
        isLoadingProduct = true
        defer { isLoadingProduct = false }

        do {
            let products = try await Product.products(for: [Self.lifetimeProductID])
            lifetimeProduct = products.first
        } catch {
            lifetimeProduct = nil
        }
    }

    @discardableResult
    func purchaseLifetime() async -> Bool {
        statusMessage = nil

        if lifetimeProduct == nil {
            await loadProducts()
        }

        guard let product = lifetimeProduct else {
            statusMessage = "جاري تجهيز الشراء عبر App Store. تأكد من الاتصال بالإنترنت أو ربط المنتج (\(Self.lifetimeProductID)) في App Store Connect."
            return false
        }

        isPurchasing = true
        defer { isPurchasing = false }

        do {
            let result = try await product.purchase()
            switch result {
            case .success(let verification):
                let transaction = try checkVerified(verification)
                await transaction.finish()
                setProUnlocked(true)
                statusMessage = "تم تفعيل النسخة الكاملة مدى الحياة بنجاح!"
                return true
            case .userCancelled:
                statusMessage = nil
                return false
            case .pending:
                statusMessage = "عملية الشراء بانتظار الموافقة (مثل موافقة العائلة)."
                return false
            @unknown default:
                statusMessage = "تعذّر إتمام عملية الشراء، يرجى المحاولة مجدداً."
                return false
            }
        } catch {
            statusMessage = "حدث خطأ أثناء الشراء: \(error.localizedDescription)"
            return false
        }
    }

    func restorePurchases() async {
        statusMessage = nil
        isPurchasing = true
        defer { isPurchasing = false }

        do {
            try await AppStore.sync()
        } catch {
            // Continue checking existing entitlements even if sync fails
        }

        await checkEntitlements()

        if isProUnlocked {
            statusMessage = "تمت استعادة النسخة الكاملة مدى الحياة بنجاح!"
        } else {
            statusMessage = "لم يتم العثور على عملية شراء سابقة لهذا الحساب."
        }
    }

    func checkEntitlements() async {
        var unlocked = false
        for await result in Transaction.currentEntitlements {
            if case .verified(let transaction) = result,
               transaction.productID == Self.lifetimeProductID,
               transaction.revocationDate == nil {
                unlocked = true
            }
        }
        if unlocked != isProUnlocked {
            setProUnlocked(unlocked)
        }
    }

    private func listenForTransactions() -> Task<Void, Never> {
        Task { [weak self] in
            for await result in Transaction.updates {
                guard let self else { return }
                if case .verified(let transaction) = result {
                    if transaction.productID == Self.lifetimeProductID {
                        self.setProUnlocked(transaction.revocationDate == nil)
                    }
                    await transaction.finish()
                }
            }
        }
    }

    private func checkVerified<T>(_ result: VerificationResult<T>) throws -> T {
        switch result {
        case .unverified(_, let error):
            throw error
        case .verified(let safe):
            return safe
        }
    }

    private func setProUnlocked(_ unlocked: Bool) {
        isProUnlocked = unlocked
        UserDefaults.standard.set(unlocked, forKey: proCacheKey)
    }
}
