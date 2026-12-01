import SwiftUI

struct HomeDashboardView: View {
    @Binding var selectedTab: Int

    @EnvironmentObject private var progressStore: UserProgressStore
    @EnvironmentObject private var storeManager: StoreManager
    @Environment(\.horizontalSizeClass) private var hSize

    @State private var activePracticeSession: PracticeSessionConfig?
    @State private var activeMockSession: MockExamSessionConfig?
    @State private var paywallTrigger: PaywallTrigger?
    @State private var showWordPdfConverter: Bool = false
    @State private var quoteIndex: Int = Int.random(in: 0..<Self.motivationalQuotes.count)

    private static let motivationalQuotes: [String] = [
        "كل سؤال تحلّه اليوم يقرّبك خطوة حقيقية نحو حلمك الجامعي — استمر بثبات.",
        "التفوّق في القدرات والتحصيلي لا يحتاج عبقرية خارقة، بل تأسيس هادئ وتدريب مستمر.",
        "أخطاؤك أثناء التدريب هي كنزك الحقيقي؛ كل خطأ تفهمه اليوم لن يتكرر في قاعة الاختبار.",
        "عشرون دقيقة مركّزة كل يوم تصنع فارقاً ضخماً في درجتك الموزونة بإذن الله.",
        "لا تقارن بدايتك بنهاية غيرك؛ ركّز على تطوّر مستواك سؤالاً بعد سؤال.",
        "الهدوء عند قراءة السؤال نصف الإجابة الصحيحة — خذ نفساً عميقاً وفكّر بذكاء.",
        "من يتقن الأساسيات ويثابر على المراجعة يصل إلى +٩٥ وهو واثق من نفسه.",
        "الاستمرارية تغلب الحماس المؤقت؛ خطوة صغيرة يومياً أفضل من جهد متقطع.",
        "أنت تبني مستقبلك الآن — اجعل تعبك اليوم فخراً لك ولأهلك غداً.",
        "توكل على الله، وابدأ بسؤال واحد الآن، فكل إنجاز عظيم يبدأ بخطوة."
    ]

    private var calmGreeting: String {
        let hour = Calendar.current.component(.hour, from: Date())
        if hour >= 5 && hour < 12 {
            return "صباح الهمّة والتركيز"
        } else if hour >= 12 && hour < 17 {
            return "طاب يومكِ بالعلم والإنجاز"
        } else {
            return "مساء الهدوء والتفوّق"
        }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    welcomeHeroCard
                    motivationalQuoteCard
                    if !storeManager.isProUnlocked {
                        freeTrialPortalCard
                    }
                    dailyGoalCard
                    isolatedExamPortalsSection
                    wordPdfConverterCard
                    calmStudyTipCard
                }
                .padding(16)
            }
            .background(CalmAmbientBackground(accent: QiyasTheme.quduratGreen))
            .navigationTitle("قياس برو")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    StudyThemeToggleButton()
                }
            }
            .fullScreenCover(item: $activePracticeSession) { session in
                PracticeSessionView(config: session)
            }
            .fullScreenCover(item: $activeMockSession) { mock in
                MockExamEngineView(config: mock)
            }
            .sheet(item: $paywallTrigger) { trigger in
                PaywallView(highlightTrack: trigger.track, trialEnded: trigger.trialEnded)
            }
            .sheet(isPresented: $showWordPdfConverter) {
                WordPdfConverterSheet()
            }
        }
    }

    private var welcomeHeroCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 14) {
                BrandBadgeLogo(size: 54)

                VStack(alignment: .leading, spacing: 4) {
                    Text(calmGreeting)
                        .font(.title3.weight(.bold))
                        .foregroundStyle(QiyasTheme.textPrimary)
                    Text("بيئة مذاكرة هادئة ومفصولة للقدرات والتحصيلي")
                        .font(.caption)
                        .foregroundStyle(QiyasTheme.textSecondary)
                }

                Spacer()

                VStack(spacing: 2) {
                    Text("🔥 \(progressStore.state.streakDays)")
                        .font(.subheadline.bold())
                        .foregroundStyle(QiyasTheme.gold)
                    Text("أيام متتالية")
                        .font(.system(size: 10, weight: .medium))
                        .foregroundStyle(QiyasTheme.textSecondary)
                }
                .padding(.horizontal, 11)
                .padding(.vertical, 8)
                .background(QiyasTheme.bgCardElevated, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
            }

            HStack(spacing: 8) {
                Image(systemName: storeManager.isProUnlocked ? "crown.fill" : "sparkles")
                    .foregroundStyle(QiyasTheme.gold)
                Text(storeManager.isProUnlocked
                     ? "النسخة الكاملة مفعّلة مدى الحياة • تحيات الطالبات أسيل و هتون بن سعود"
                     : "نتمنى لكم التوفيق والنجاح • مع تحيات الطالبات أسيل و هتون بن سعود")
                    .font(.caption.bold())
                    .foregroundStyle(QiyasTheme.gold)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 9)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(QiyasTheme.gold.opacity(0.11), in: RoundedRectangle(cornerRadius: 13, style: .continuous))
        }
        .padding(16)
        .calmCard()
    }

    private var motivationalQuoteCard: some View {
        HStack(alignment: .center, spacing: 12) {
            Image(systemName: "quote.opening")
                .font(.title3.weight(.semibold))
                .foregroundStyle(QiyasTheme.purple)
                .frame(width: 42, height: 42)
                .background(QiyasTheme.purple.opacity(0.13), in: RoundedRectangle(cornerRadius: 13, style: .continuous))

            VStack(alignment: .leading, spacing: 4) {
                Text("رسالة تحفيزية لك اليوم")
                    .font(.caption.bold())
                    .foregroundStyle(QiyasTheme.purple)
                Text(Self.motivationalQuotes[quoteIndex % Self.motivationalQuotes.count])
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(QiyasTheme.textPrimary)
                    .lineSpacing(4)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 4)

            Button {
                withAnimation(.easeInOut(duration: 0.25)) {
                    quoteIndex = (quoteIndex + 1) % Self.motivationalQuotes.count
                }
            } label: {
                Label("أخرى", systemImage: "sparkles")
                    .font(.caption2.bold())
                    .padding(.horizontal, 10)
                    .padding(.vertical, 7)
            }
            .buttonStyle(.bordered)
            .buttonBorderShape(.roundedRectangle(radius: 11))
            .tint(QiyasTheme.purple)
            .accessibilityLabel("عرض عبارة تشجيعية أخرى")
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .calmCard(accent: QiyasTheme.purple, cornerRadius: 18)
    }

    private var freeTrialPortalCard: some View {
        let qRemaining = storeManager.remainingFreeQuestions(for: .qudurat)
        let tRemaining = storeManager.remainingFreeQuestions(for: .tahsili)

        return VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 12) {
                Image(systemName: "gift.fill")
                    .font(.title2.weight(.semibold))
                    .foregroundStyle(.white)
                    .frame(width: 48, height: 48)
                    .background(
                        LinearGradient(
                            colors: [QiyasTheme.gold, QiyasTheme.quduratGreen],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        in: RoundedRectangle(cornerRadius: 14, style: .continuous)
                    )

                VStack(alignment: .leading, spacing: 3) {
                    Text("تجربة مجانية سريعة")
                        .font(.headline.bold())
                        .foregroundStyle(QiyasTheme.textPrimary)
                    Text("جرّب \(StoreManager.freeQuestionsPerTrack) أسئلة من كل مسار مجاناً قبل الترقية")
                        .font(.caption)
                        .foregroundStyle(QiyasTheme.textSecondary)
                }

                Spacer()
            }

            HStack(spacing: 10) {
                Button {
                    startFreeTrial(for: .qudurat)
                } label: {
                    VStack(spacing: 2) {
                        Text(qRemaining > 0 ? "جرّب القدرات" : "انتهت تجربة القدرات")
                            .font(.caption.bold())
                        Text("متبقي \(qRemaining) من \(StoreManager.freeQuestionsPerTrack)")
                            .font(.caption2)
                            .opacity(0.85)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 9)
                }
                .buttonStyle(.borderedProminent)
                .buttonBorderShape(.roundedRectangle(radius: 13))
                .tint(qRemaining > 0 ? QiyasTheme.quduratGreen : QiyasTheme.textSecondary)

                Button {
                    startFreeTrial(for: .tahsili)
                } label: {
                    VStack(spacing: 2) {
                        Text(tRemaining > 0 ? "جرّب التحصيلي" : "انتهت تجربة التحصيلي")
                            .font(.caption.bold())
                        Text("متبقي \(tRemaining) من \(StoreManager.freeQuestionsPerTrack)")
                            .font(.caption2)
                            .opacity(0.85)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 9)
                }
                .buttonStyle(.borderedProminent)
                .buttonBorderShape(.roundedRectangle(radius: 13))
                .tint(tRemaining > 0 ? QiyasTheme.tahsiliBlue : QiyasTheme.textSecondary)
            }

            Button {
                paywallTrigger = PaywallTrigger(track: nil, trialEnded: false)
            } label: {
                HStack(spacing: 6) {
                    Image(systemName: "crown.fill")
                    Text("فتح جميع الخصائص بدفعة واحدة مدى الحياة")
                }
                .font(.caption.bold())
                .frame(maxWidth: .infinity)
                .padding(.vertical, 9)
            }
            .buttonStyle(.bordered)
            .buttonBorderShape(.roundedRectangle(radius: 12))
            .tint(QiyasTheme.gold)
        }
        .padding(16)
        .calmCard(accent: QiyasTheme.gold)
    }

    private func startFreeTrial(for track: ExamTrack) {
        let remaining = storeManager.remainingFreeQuestions(for: track)
        guard remaining > 0 else {
            paywallTrigger = PaywallTrigger(track: track, trialEnded: true)
            return
        }
        let qs = Array(QiyasQuestionBank.questions(for: track).shuffled().prefix(remaining))
        activePracticeSession = PracticeSessionConfig(
            title: "تجربة \(track.shortTitle) المجانية",
            track: track,
            mode: .tutor,
            questions: qs,
            secondsPerQuestion: 60
        )
    }

    private var dailyGoalCard: some View {
        let today = progressStore.state.todayAnswered
        let goal = max(1, progressStore.state.dailyGoal)
        let pct = min(1.0, Double(today) / Double(goal))
        let pctInt = Int((pct * 100).rounded())

        return HStack(spacing: 14) {
            CalmCircularRingView(
                progress: pct,
                color: today >= goal ? QiyasTheme.gold : QiyasTheme.quduratGreen,
                size: 58,
                lineWidth: 6.5,
                centerText: "\(pctInt)٪"
            )

            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Label("هدف المذاكرة اليومي", systemImage: "target")
                        .font(.subheadline.bold())
                        .foregroundStyle(QiyasTheme.quduratGreen)
                    Spacer()
                    Text("\(today) / \(goal) سؤالاً")
                        .font(.subheadline.bold())
                        .foregroundStyle(QiyasTheme.textPrimary)
                }

                ProgressView(value: pct)
                    .tint(today >= goal ? QiyasTheme.gold : QiyasTheme.quduratGreen)

                Text(today >= goal
                     ? "أحسنت! أتممت هدفك اليومي بثبات."
                     : "تبقّى لك \(max(0, goal - today)) سؤالاً لإتمام وردك اليومي.")
                    .font(.caption2)
                    .foregroundStyle(QiyasTheme.textSecondary)
            }
        }
        .padding(16)
        .calmCard()
    }

    private var isolatedExamPortalsSection: some View {
        let cols = hSize == .regular
            ? [GridItem(.flexible(), spacing: 14), GridItem(.flexible(), spacing: 14)]
            : [GridItem(.flexible())]

        return VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("بوابات الاختبارات المستقلة")
                    .font(.headline.bold())
                    .foregroundStyle(QiyasTheme.textPrimary)
                Spacer()
                Text("مساران مفصولان")
                    .font(.caption2.bold())
                    .foregroundStyle(QiyasTheme.textSecondary)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(QiyasTheme.bgCardElevated, in: Capsule())
            }

            LazyVGrid(columns: cols, spacing: 14) {
                examPortalCard(track: .qudurat, targetTab: 1, mockId: "mock_qudurat_full")
                examPortalCard(track: .tahsili, targetTab: 2, mockId: "mock_tahsili_full")
            }
        }
    }

    private func examPortalCard(track: ExamTrack, targetTab: Int, mockId: String) -> some View {
        let color = QiyasTheme.color(for: track)
        let accuracy = progressStore.accuracy(for: track)
        let answered = progressStore.answeredCount(for: track)
        let totalQs = QiyasQuestionBank.questions(for: track).count
        let wrongCount = progressStore.wrongQuestions(for: track).count
        let mockBlueprint = QiyasQuestionBank.mockBlueprints.first(where: { $0.id == mockId })

        return VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 12) {
                Image(systemName: track.iconName)
                    .font(.title2.weight(.semibold))
                    .foregroundStyle(.white)
                    .frame(width: 50, height: 50)
                    .background(
                        LinearGradient(
                            colors: [color, color.opacity(0.78)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        in: RoundedRectangle(cornerRadius: 15, style: .continuous)
                    )

                VStack(alignment: .leading, spacing: 3) {
                    Text(track.title)
                        .font(.headline.bold())
                        .foregroundStyle(QiyasTheme.textPrimary)
                    Text("\(track.sections.count) أقسام مستقلة • \(totalQs) سؤالاً")
                        .font(.caption.weight(.medium))
                        .foregroundStyle(color)
                }

                Spacer()

                CalmCircularRingView(
                    progress: Double(accuracy) / 100.0,
                    color: color,
                    size: 46,
                    lineWidth: 5,
                    centerText: "\(accuracy)٪"
                )
            }

            Text(track.subtitle)
                .font(.caption)
                .foregroundStyle(QiyasTheme.textSecondary)
                .lineSpacing(3)

            HStack(spacing: 8) {
                MetricPillView(title: "الإتقان", value: "\(accuracy)٪", color: color)
                MetricPillView(title: "تم حلّه", value: "\(answered)", color: QiyasTheme.textPrimary)
                MetricPillView(title: "أخطاء", value: "\(wrongCount)", color: wrongCount > 0 ? QiyasTheme.danger : QiyasTheme.success)
            }

            Button {
                selectedTab = targetTab
            } label: {
                Label("فتح قسم \(track.shortTitle) بالكامل", systemImage: "arrow.left.circle.fill")
                    .font(.subheadline.bold())
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
            }
            .buttonStyle(.borderedProminent)
            .buttonBorderShape(.roundedRectangle(radius: 14))
            .tint(color)

            HStack(spacing: 10) {
                Button {
                    if storeManager.isProUnlocked {
                        let qs = Array(QiyasQuestionBank.questions(for: track).shuffled().prefix(12))
                        activePracticeSession = PracticeSessionConfig(
                            title: "تدريب مكثف: \(track.shortTitle)",
                            track: track,
                            mode: .intensiveTimed,
                            questions: qs,
                            secondsPerQuestion: 45
                        )
                    } else {
                        let remaining = storeManager.remainingFreeQuestions(for: track)
                        if remaining > 0 {
                            let qs = Array(QiyasQuestionBank.questions(for: track).shuffled().prefix(remaining))
                            activePracticeSession = PracticeSessionConfig(
                                title: "تجربة \(track.shortTitle) المجانية",
                                track: track,
                                mode: .intensiveTimed,
                                questions: qs,
                                secondsPerQuestion: 45
                            )
                        } else {
                            paywallTrigger = PaywallTrigger(track: track, trialEnded: true)
                        }
                    }
                } label: {
                    Label(storeManager.isProUnlocked ? "تدريب مكثف" : "تجربة مكثفة", systemImage: "flame.fill")
                        .font(.caption.bold())
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 9)
                }
                .buttonStyle(.bordered)
                .buttonBorderShape(.roundedRectangle(radius: 12))
                .tint(QiyasTheme.gold)

                if let bp = mockBlueprint {
                    Button {
                        if storeManager.isProUnlocked {
                            let qs = QiyasQuestionBank.buildMockQuestions(for: bp)
                            activeMockSession = MockExamSessionConfig(blueprint: bp, questions: qs)
                        } else {
                            paywallTrigger = PaywallTrigger(track: track, trialEnded: false)
                        }
                    } label: {
                        Label(
                            "اختبار افتراضي",
                            systemImage: storeManager.isProUnlocked ? "desktopcomputer" : "lock.fill"
                        )
                        .font(.caption.bold())
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 9)
                    }
                    .buttonStyle(.bordered)
                    .buttonBorderShape(.roundedRectangle(radius: 12))
                    .tint(color)
                }
            }
        }
        .padding(16)
        .calmCard(accent: color)
    }

    private var wordPdfConverterCard: some View {
        HStack(spacing: 12) {
            Image(systemName: storeManager.isProUnlocked ? "doc.richtext.fill" : "lock.fill")
                .font(.title3.weight(.semibold))
                .foregroundStyle(QiyasTheme.gold)
                .frame(width: 44, height: 44)
                .background(QiyasTheme.gold.opacity(0.14), in: RoundedRectangle(cornerRadius: 13))

            VStack(alignment: .leading, spacing: 3) {
                HStack(spacing: 6) {
                    Text("محوّل الملفات: Word ↔ PDF")
                        .font(.subheadline.bold())
                        .foregroundStyle(QiyasTheme.textPrimary)
                    Text(storeManager.isProUnlocked ? "مفعّل" : "النسخة الكاملة")
                        .font(.caption2.bold())
                        .foregroundStyle(QiyasTheme.gold)
                        .padding(.horizontal, 7)
                        .padding(.vertical, 2)
                        .background(QiyasTheme.gold.opacity(0.14), in: Capsule())
                }
                Text("حوّل ملخصاتك بين Word (.docx) وPDF بضغطة واحدة داخل جهازك.")
                    .font(.caption2)
                    .foregroundStyle(QiyasTheme.textSecondary)
            }

            Spacer()

            Button {
                if storeManager.isProUnlocked {
                    showWordPdfConverter = true
                } else {
                    paywallTrigger = PaywallTrigger(track: nil, trialEnded: false)
                }
            } label: {
                Text(storeManager.isProUnlocked ? "فتح" : "ترقية")
                    .font(.caption.bold())
            }
            .buttonStyle(.borderedProminent)
            .buttonBorderShape(.roundedRectangle(radius: 11))
            .tint(QiyasTheme.gold)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .calmCard(accent: QiyasTheme.gold, cornerRadius: 18)
    }

    private var calmStudyTipCard: some View {
        HStack(spacing: 12) {
            Image(systemName: "leaf.fill")
                .font(.title3)
                .foregroundStyle(QiyasTheme.quduratGreen)
                .frame(width: 40, height: 40)
                .background(QiyasTheme.quduratGreen.opacity(0.12), in: RoundedRectangle(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 3) {
                Text("نصيحة للمذاكرة الهادئة")
                    .font(.caption.bold())
                    .foregroundStyle(QiyasTheme.textPrimary)
                Text("خصّصي ٢٠ دقيقة يومياً لمراجعة الأخطاء السابقة قبل البدء بموضوع جديد لترسيخ الفكرة بثبات وهدوء.")
                    .font(.caption2)
                    .foregroundStyle(QiyasTheme.textSecondary)
                    .lineSpacing(3)
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .calmCard(cornerRadius: 18)
    }
}
