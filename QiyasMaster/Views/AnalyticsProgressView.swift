import SwiftUI

struct AnalyticsProgressView: View {
    @EnvironmentObject private var progressStore: UserProgressStore
    @State private var selectedTrack: ExamTrack = .qudurat
    @State private var showResetConfirm = false

    private var trackColor: Color { QiyasTheme.color(for: selectedTrack) }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Picker("اختر الاختبار", selection: $selectedTrack) {
                        Text("اختبار القدرات العامة").tag(ExamTrack.qudurat)
                        Text("الاختبار التحصيلي").tag(ExamTrack.tahsili)
                    }
                    .pickerStyle(.segmented)

                    trackSummaryCard
                    trackSectionsAccuracyCard
                    trackMockHistoryCard
                    settingsGoalCard
                    dedicationFooterCard
                }
                .padding(16)
            }
            .background(CalmAmbientBackground(accent: trackColor))
            .navigationTitle("إحصائياتي وتقاريري")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    StudyThemeToggleButton()
                }
            }
            .alert("إعادة ضبط سجل \(selectedTrack.shortTitle)؟", isPresented: $showResetConfirm) {
                Button("إلغاء", role: .cancel) {}
                Button("إعادة الضبط", role: .destructive) {
                    progressStore.resetProgress(for: selectedTrack)
                }
            } message: {
                Text("سيتم تصفير إحصائيات \(selectedTrack.title) وبنك أخطائه وسجل اختباراته فقط دون المساس بالاختبار الآخر.")
            }
        }
    }

    private var trackSummaryCard: some View {
        let answered = progressStore.answeredCount(for: selectedTrack)
        let accuracy = progressStore.accuracy(for: selectedTrack)
        let wrongCount = progressStore.wrongQuestions(for: selectedTrack).count
        let mocksCount = progressStore.mockResults(for: selectedTrack).count

        return VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 12) {
                Image(systemName: selectedTrack.iconName)
                    .font(.title3.weight(.semibold))
                    .foregroundStyle(trackColor)
                    .frame(width: 42, height: 42)
                    .background(trackColor.opacity(0.13), in: RoundedRectangle(cornerRadius: 12, style: .continuous))

                Text("ملخص أداء \(selectedTrack.title)")
                    .font(.headline.bold())
                    .foregroundStyle(QiyasTheme.textPrimary)

                Spacer()

                CalmCircularRingView(
                    progress: Double(accuracy) / 100.0,
                    color: trackColor,
                    size: 46,
                    lineWidth: 5,
                    centerText: "\(accuracy)٪"
                )
            }

            HStack(spacing: 10) {
                MetricPillView(title: "تم حلّه", value: "\(answered)", color: QiyasTheme.textPrimary)
                MetricPillView(title: "نسبة الإتقان", value: "\(accuracy)٪", color: trackColor)
                MetricPillView(title: "الأخطاء", value: "\(wrongCount)", color: wrongCount > 0 ? QiyasTheme.danger : QiyasTheme.success)
                MetricPillView(title: "الافتراضية", value: "\(mocksCount)", color: QiyasTheme.gold)
            }
        }
        .padding(16)
        .calmCard(accent: trackColor)
    }

    private var trackSectionsAccuracyCard: some View {
        VStack(alignment: .leading, spacing: 13) {
            Text("أقسام \(selectedTrack.shortTitle)")
                .font(.headline.bold())
                .foregroundStyle(QiyasTheme.textPrimary)

            ForEach(selectedTrack.sections) { section in
                let stat = progressStore.stat(for: section)
                let color = QiyasTheme.color(for: section)
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Label(section.title, systemImage: section.iconName)
                            .font(.subheadline.bold())
                            .foregroundStyle(QiyasTheme.textPrimary)
                        Spacer()
                        Text("\(stat.correct)/\(stat.answered) (\(stat.accuracy)٪)")
                            .font(.caption.bold())
                            .foregroundStyle(color)
                    }
                    ProgressView(value: Double(stat.accuracy), total: 100.0)
                        .tint(color)
                }
            }
        }
        .padding(16)
        .calmCard()
    }

    private var trackMockHistoryCard: some View {
        let trackResults = progressStore.mockResults(for: selectedTrack)
        return VStack(alignment: .leading, spacing: 12) {
            Text("سجل الاختبارات الافتراضية لـ\(selectedTrack.shortTitle)")
                .font(.headline.bold())
                .foregroundStyle(QiyasTheme.textPrimary)

            if trackResults.isEmpty {
                Text("لم تكمل أي اختبار افتراضي لـ\(selectedTrack.shortTitle) بعد.")
                    .font(.caption)
                    .foregroundStyle(QiyasTheme.textSecondary)
            } else {
                ForEach(trackResults) { result in
                    HStack {
                        VStack(alignment: .leading, spacing: 3) {
                            Text(result.examTitle)
                                .font(.subheadline.bold())
                                .foregroundStyle(QiyasTheme.textPrimary)
                            Text(result.date.formatted(date: .abbreviated, time: .shortened))
                                .font(.caption2)
                                .foregroundStyle(QiyasTheme.textSecondary)
                        }
                        Spacer()
                        VStack(alignment: .trailing, spacing: 2) {
                            Text("\(result.percentage)٪")
                                .font(.headline.bold())
                                .foregroundStyle(trackColor)
                            Text("\(result.correctAnswers)/\(result.totalQuestions)")
                                .font(.caption2)
                                .foregroundStyle(QiyasTheme.textSecondary)
                        }
                    }
                    .padding(12)
                    .background(QiyasTheme.bgCardElevated, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
                }
            }
        }
        .padding(16)
        .calmCard()
    }

    private var settingsGoalCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("إعدادات المذاكرة والمظهر")
                .font(.headline.bold())
                .foregroundStyle(QiyasTheme.textPrimary)

            HStack {
                Text("أجواء العرض:")
                    .font(.subheadline)
                    .foregroundStyle(QiyasTheme.textSecondary)
                Spacer()
                StudyThemeToggleButton()
            }

            Stepper(
                "الهدف اليومي: \(progressStore.state.dailyGoal) سؤالاً",
                value: Binding(
                    get: { progressStore.state.dailyGoal },
                    set: { progressStore.updateDailyGoal($0) }
                ),
                in: 5...100,
                step: 5
            )
            .foregroundStyle(QiyasTheme.textPrimary)

            Button(role: .destructive) {
                showResetConfirm = true
            } label: {
                Label("إعادة ضبط تقدم \(selectedTrack.shortTitle) فقط", systemImage: "trash")
                    .font(.subheadline.bold())
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
            }
            .buttonStyle(.bordered)
            .buttonBorderShape(.roundedRectangle(radius: 12))
            .tint(QiyasTheme.danger)
        }
        .padding(16)
        .calmCard()
    }

    private var dedicationFooterCard: some View {
        VStack(spacing: 6) {
            Image(systemName: "sparkles")
                .font(.title3)
                .foregroundStyle(QiyasTheme.gold)
            Text("نتمنى لكم التوفيق والنجاح")
                .font(.subheadline.bold())
                .foregroundStyle(QiyasTheme.textPrimary)
            Text("مع تحيات الطالبات أسيل و هتون بن سعود")
                .font(.caption.bold())
                .foregroundStyle(QiyasTheme.gold)
        }
        .multilineTextAlignment(.center)
        .padding(16)
        .frame(maxWidth: .infinity)
        .calmCard(accent: QiyasTheme.gold, cornerRadius: 20)
    }
}
