import SwiftUI

struct HomeDashboardView: View {
    @Binding var selectedTab: Int

    @EnvironmentObject private var progressStore: UserProgressStore
    @Environment(\.horizontalSizeClass) private var hSize

    @State private var activePracticeSession: PracticeSessionConfig?
    @State private var activeMockSession: MockExamSessionConfig?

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
                    dailyGoalCard
                    isolatedExamPortalsSection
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
                Image(systemName: "sparkles")
                    .foregroundStyle(QiyasTheme.gold)
                Text("نتمنى لكم التوفيق والنجاح • مع تحيات الطالبات أسيل و هتون بن سعود")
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
                    let qs = Array(QiyasQuestionBank.questions(for: track).shuffled().prefix(12))
                    activePracticeSession = PracticeSessionConfig(
                        title: "تدريب مكثف: \(track.shortTitle)",
                        track: track,
                        mode: .intensiveTimed,
                        questions: qs,
                        secondsPerQuestion: 45
                    )
                } label: {
                    Label("تدريب مكثف", systemImage: "flame.fill")
                        .font(.caption.bold())
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 9)
                }
                .buttonStyle(.bordered)
                .buttonBorderShape(.roundedRectangle(radius: 12))
                .tint(QiyasTheme.gold)

                if let bp = mockBlueprint {
                    Button {
                        let qs = QiyasQuestionBank.buildMockQuestions(for: bp)
                        activeMockSession = MockExamSessionConfig(blueprint: bp, questions: qs)
                    } label: {
                        Label("اختبار افتراضي", systemImage: "desktopcomputer")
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
