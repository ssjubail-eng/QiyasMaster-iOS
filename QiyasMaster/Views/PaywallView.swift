import SwiftUI

struct PaywallTrigger: Identifiable, Hashable {
    let id = UUID()
    let track: ExamTrack?
    let trialEnded: Bool
}

struct PaywallView: View {
    var highlightTrack: ExamTrack? = nil
    var trialEnded: Bool = false

    @EnvironmentObject private var storeManager: StoreManager
    @Environment(\.dismiss) private var dismiss
    @State private var showPrivacySheet = false

    private var accentColor: Color {
        if let track = highlightTrack {
            return QiyasTheme.color(for: track)
        }
        return QiyasTheme.quduratGreen
    }

    private var headerTitle: String {
        if trialEnded, let track = highlightTrack {
            return "أنهيت التجربة المجانية في \(track.shortTitle)"
        }
        if trialEnded {
            return "انتهت أسئلة التجربة المجانية"
        }
        return "النسخة الكاملة مدى الحياة"
    }

    private var headerSubtitle: String {
        if trialEnded {
            return "افتح جميع الأسئلة والشروحات والاختبارات الافتراضية بدفعة واحدة فقط مدى الحياة."
        }
        return "استمتع بوصول دائم وغير محدود لجميع أقسام القدرات والتحصيلي بدون اشتراكات متكررة."
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    heroHeaderCard
                    trialQuotaSummaryCard
                    featuresListCard
                    purchaseActionCard
                    legalFooterLinks
                }
                .padding(16)
            }
            .background(CalmAmbientBackground(accent: accentColor))
            .navigationTitle("النسخة الكاملة")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("إغلاق") {
                        dismiss()
                    }
                    .foregroundStyle(QiyasTheme.textSecondary)
                }
            }
            .sheet(isPresented: $showPrivacySheet) {
                AppPrivacyDisclaimerSheet()
            }
            .onChange(of: storeManager.isProUnlocked) { _, unlocked in
                if unlocked {
                    dismiss()
                }
            }
        }
        .studyAppearance()
        .environment(\.layoutDirection, .rightToLeft)
    }

    private var heroHeaderCard: some View {
        VStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(QiyasTheme.gold.opacity(0.15))
                    .frame(width: 78, height: 78)
                Image(systemName: "crown.fill")
                    .font(.system(size: 34, weight: .semibold))
                    .foregroundStyle(QiyasTheme.gold)
            }

            Text("دفعة واحدة فقط • مدى الحياة")
                .font(.caption.bold())
                .foregroundStyle(QiyasTheme.gold)
                .padding(.horizontal, 12)
                .padding(.vertical, 5)
                .background(QiyasTheme.gold.opacity(0.13), in: Capsule())

            Text(headerTitle)
                .font(.title3.bold())
                .foregroundStyle(QiyasTheme.textPrimary)
                .multilineTextAlignment(.center)

            Text(headerSubtitle)
                .font(.subheadline)
                .foregroundStyle(QiyasTheme.textSecondary)
                .multilineTextAlignment(.center)
                .lineSpacing(4)
        }
        .padding(18)
        .frame(maxWidth: .infinity)
        .calmCard(accent: QiyasTheme.gold, cornerRadius: 22)
    }

    private var trialQuotaSummaryCard: some View {
        let qRemaining = storeManager.remainingFreeQuestions(for: .qudurat)
        let tRemaining = storeManager.remainingFreeQuestions(for: .tahsili)

        return HStack(spacing: 10) {
            MetricPillView(
                title: "تجربة القدرات المتبقية",
                value: "\(qRemaining) من \(StoreManager.freeQuestionsPerTrack)",
                color: qRemaining > 0 ? QiyasTheme.quduratGreen : QiyasTheme.danger
            )
            MetricPillView(
                title: "تجربة التحصيلي المتبقية",
                value: "\(tRemaining) من \(StoreManager.freeQuestionsPerTrack)",
                color: tRemaining > 0 ? QiyasTheme.tahsiliBlue : QiyasTheme.danger
            )
        }
    }

    private var featuresListCard: some View {
        let totalQuestions = QiyasQuestionBank.allQuestions.count
        let totalLaws = QiyasQuestionBank.studyLaws.count
        let totalMocks = QiyasQuestionBank.mockBlueprints.count

        return VStack(alignment: .leading, spacing: 12) {
            Text("ماذا تحصل عند فتح النسخة الكاملة؟")
                .font(.headline.bold())
                .foregroundStyle(QiyasTheme.textPrimary)

            featureRow(
                icon: "checkmark.seal.fill",
                color: QiyasTheme.quduratGreen,
                title: "بنك الأسئلة الكامل (\(totalQuestions)+ سؤالاً)",
                subtitle: "جميع أسئلة القدرات (كمي ولفظي) والتحصيلي (٤ مواد) مع الشرح والتكتيكات."
            )
            featureRow(
                icon: "desktopcomputer",
                color: QiyasTheme.tahsiliBlue,
                title: "\(totalMocks) اختبارات افتراضية محاكية للاختبار",
                subtitle: "مؤقت حقيقي، خريطة تنقل للأسئلة، وتقرير أداء مفصل لكل قسم."
            )
            featureRow(
                icon: "arrow.triangle.2.circlepath.circle.fill",
                color: QiyasTheme.danger,
                title: "بنك الأخطاء والأسئلة المحفوظة وتخصيص المواضيع",
                subtitle: "تدرّب حسب الموضوع ومستوى الصعوبة وراجع أخطاءك تلقائياً."
            )
            featureRow(
                icon: "books.vertical.fill",
                color: QiyasTheme.gold,
                title: "ملخص \(totalLaws) قانوناً واستراتيجية + مسودة الرسم",
                subtitle: "قواعد الحل السريع والأشكال الهندسية ولوح المسودة الرياضي."
            )
            featureRow(
                icon: "plus.forwardslash.minus",
                color: QiyasTheme.quduratGreen,
                title: "آلة حاسبة علمية احترافية للرياضيات والفيزياء",
                subtitle: "دوال مثلثية ولوغاريتمية وجذور وثوابت الفيزياء مدمجة داخل الاختبارات."
            )
            featureRow(
                icon: "doc.richtext.fill",
                color: QiyasTheme.tahsiliBlue,
                title: "محوّل ملفات Word ↔ PDF الاحترافي",
                subtitle: "تحويل مستندات Word إلى PDF والعكس فوراً على جهازك."
            )
            featureRow(
                icon: "infinity",
                color: QiyasTheme.purple,
                title: "تفعيل دائم بدون أي رسوم شهرية",
                subtitle: "ادفع مرة واحدة فقط واحصل على جميع الأسئلة والتحديثات المستقبلية."
            )
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .calmCard(cornerRadius: 20)
    }

    private func featureRow(icon: String, color: Color, title: String, subtitle: String) -> some View {
        HStack(alignment: .top, spacing: 11) {
            Image(systemName: icon)
                .font(.body.weight(.semibold))
                .foregroundStyle(color)
                .frame(width: 34, height: 34)
                .background(color.opacity(0.13), in: RoundedRectangle(cornerRadius: 10, style: .continuous))

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.subheadline.bold())
                    .foregroundStyle(QiyasTheme.textPrimary)
                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(QiyasTheme.textSecondary)
                    .lineSpacing(3)
            }
        }
    }

    private var purchaseActionCard: some View {
        VStack(spacing: 12) {
            if let status = storeManager.statusMessage {
                Text(status)
                    .font(.caption.bold())
                    .foregroundStyle(storeManager.isProUnlocked ? QiyasTheme.success : QiyasTheme.gold)
                    .multilineTextAlignment(.center)
                    .padding(11)
                    .frame(maxWidth: .infinity)
                    .background(QiyasTheme.bgCardElevated, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
            }

            Button {
                Task {
                    await storeManager.purchaseLifetime()
                }
            } label: {
                HStack(spacing: 8) {
                    if storeManager.isPurchasing {
                        ProgressView()
                            .tint(.white)
                    } else {
                        Image(systemName: "lock.open.fill")
                    }

                    if let product = storeManager.lifetimeProduct {
                        Text("فتح النسخة الكاملة مدى الحياة — \(product.displayPrice)")
                    } else {
                        Text("فتح النسخة الكاملة مدى الحياة (دفعة واحدة)")
                    }
                }
                .font(.headline.bold())
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
            }
            .buttonStyle(.borderedProminent)
            .buttonBorderShape(.roundedRectangle(radius: 15))
            .tint(QiyasTheme.quduratGreen)
            .disabled(storeManager.isPurchasing)

            if storeManager.lifetimeProduct == nil && !storeManager.isLoadingProduct {
                Button {
                    Task { await storeManager.loadProducts() }
                } label: {
                    Label("تحديث السعر من App Store", systemImage: "arrow.clockwise")
                        .font(.caption.bold())
                }
                .tint(QiyasTheme.tahsiliBlue)
            }

            Button {
                Task {
                    await storeManager.restorePurchases()
                }
            } label: {
                Text("استعادة المشتريات السابقة")
                    .font(.subheadline.bold())
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
            }
            .buttonStyle(.bordered)
            .buttonBorderShape(.roundedRectangle(radius: 13))
            .tint(QiyasTheme.textSecondary)
            .disabled(storeManager.isPurchasing)
        }
        .padding(16)
        .calmCard(cornerRadius: 20)
    }

    private var legalFooterLinks: some View {
        VStack(spacing: 8) {
            Text("يتم الدفع مرة واحدة فقط عبر حساب Apple App Store ولا يوجد أي اشتراك تلقائي. يمكن استعادة الشراء على أي جهاز مسجّل بنفس حساب Apple.")
                .font(.caption2)
                .foregroundStyle(QiyasTheme.textSecondary)
                .multilineTextAlignment(.center)
                .lineSpacing(3)

            Button {
                showPrivacySheet = true
            } label: {
                Text("سياسة الخصوصية وإخلاء المسؤولية")
                    .font(.caption2.bold())
                    .foregroundStyle(QiyasTheme.tahsiliBlue)
            }
        }
        .padding(.horizontal, 8)
        .padding(.bottom, 12)
    }
}

struct AppPrivacyDisclaimerSheet: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    infoBlock(
                        icon: "hand.raised.fill",
                        color: QiyasTheme.quduratGreen,
                        title: "الخصوصية وحفظ البيانات",
                        text: "يحترم تطبيق قياس برو خصوصيتك بالكامل؛ يتم حفظ تقدمك الدراسي، إجاباتك، والأسئلة المحفوظة محلياً على جهازك فقط دون جمع أي بيانات شخصية أو مشاركتها مع أطراف خارجية."
                    )

                    infoBlock(
                        icon: "creditcard.fill",
                        color: QiyasTheme.gold,
                        title: "نظام الشراء لمرة واحدة",
                        text: "يمنحك التطبيق تجربة مجانية تتضمن ٥ أسئلة في مسار القدرات و٥ أسئلة في مسار التحصيلي. فتح النسخة الكاملة يتم بدفعة واحدة لمرة واحدة عبر متجر App Store بدون أي رسوم دورية، مع إمكانية الاستعادة في أي وقت."
                    )

                    infoBlock(
                        icon: "info.circle.fill",
                        color: QiyasTheme.tahsiliBlue,
                        title: "إخلاء المسؤولية التعليمية",
                        text: "تطبيق قياس برو هو منصة تدريبية تعليمية مستقلة لمساعدة طلاب المرحلة الثانوية على التأسيس والممارسة، ولا يتبع أو يمثّل أي جهة رسمية أو حكومية."
                    )
                }
                .padding(16)
            }
            .background(CalmAmbientBackground(accent: QiyasTheme.tahsiliBlue))
            .navigationTitle("الخصوصية وإخلاء المسؤولية")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("تم") { dismiss() }
                }
            }
        }
        .studyAppearance()
        .environment(\.layoutDirection, .rightToLeft)
    }

    private func infoBlock(icon: String, color: Color, title: String, text: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Label(title, systemImage: icon)
                .font(.headline.bold())
                .foregroundStyle(color)
            Text(text)
                .font(.subheadline)
                .foregroundStyle(QiyasTheme.textPrimary)
                .lineSpacing(5)
        }
        .padding(15)
        .frame(maxWidth: .infinity, alignment: .leading)
        .calmCard(accent: color, cornerRadius: 18)
    }
}
