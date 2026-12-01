import SwiftUI

struct MockExamEngineView: View {
    let config: MockExamSessionConfig

    @EnvironmentObject private var progressStore: UserProgressStore
    @Environment(\.dismiss) private var dismiss

    @State private var hasStarted = false
    @State private var isFinished = false
    @State private var currentIndex = 0
    @State private var answers: [String: Int] = [:]
    @State private var flaggedIds: Set<String> = []
    @State private var remainingSeconds = 0
    @State private var showNavigatorSheet = false
    @State private var showFinishConfirmation = false
    @State private var reviewFilter: ReviewFilter = .all
    @State private var savedResult: MockExamResult?
    @State private var showScratchpad = false
    @State private var showScientificCalculator = false

    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    enum ReviewFilter: String, CaseIterable, Identifiable {
        case all = "الكل"
        case wrongOnly = "الأخطاء فقط"
        case flaggedOnly = "المؤشّرة"
        var id: String { rawValue }
    }

    private var currentQuestion: TrainingQuestion? {
        guard currentIndex >= 0 && currentIndex < config.questions.count else { return nil }
        return config.questions[currentIndex]
    }

    var body: some View {
        NavigationStack {
            Group {
                if !hasStarted {
                    preExamBriefingView
                } else if isFinished {
                    examResultReportView
                } else if let q = currentQuestion {
                    activeExamBody(q)
                }
            }
            .background(CalmAmbientBackground(accent: QiyasTheme.color(for: config.blueprint.track)))
            .navigationTitle(config.blueprint.title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button(isFinished ? "إغلاق" : "انسحاب") {
                        dismiss()
                    }
                    .foregroundStyle(QiyasTheme.textSecondary)
                }
                if hasStarted && !isFinished {
                    ToolbarItemGroup(placement: .topBarTrailing) {
                        if let q = currentQuestion, q.section == .math || q.section == .physics {
                            Button {
                                showScientificCalculator = true
                            } label: {
                                Image(systemName: "plus.forwardslash.minus")
                                    .foregroundStyle(QiyasTheme.gold)
                            }
                        }
                        Button {
                            showScratchpad = true
                        } label: {
                            Image(systemName: "pencil.and.outline")
                                .foregroundStyle(QiyasTheme.quduratGreen)
                        }
                        Button {
                            showNavigatorSheet = true
                        } label: {
                            Label("الأسئلة", systemImage: "square.grid.3x3.fill")
                        }
                    }
                }
            }
            .onAppear {
                remainingSeconds = config.blueprint.durationMinutes * 60
            }
            .onReceive(timer) { _ in
                guard hasStarted && !isFinished else { return }
                if remainingSeconds > 0 {
                    remainingSeconds -= 1
                } else {
                    finalizeExam()
                }
            }
            .sheet(isPresented: $showNavigatorSheet) {
                questionNavigatorSheet
            }
            .sheet(isPresented: $showScratchpad) {
                if let q = currentQuestion {
                    MathScratchpadSheet(questionPrompt: q.prompt)
                }
            }
            .sheet(isPresented: $showScientificCalculator) {
                if let q = currentQuestion {
                    ScientificCalculatorSheet(subjectTitle: q.section.title)
                }
            }
            .alert("تسليم الاختبار الافتراضي؟", isPresented: $showFinishConfirmation) {
                Button("مراجعة الأسئلة", role: .cancel) {}
                Button("تسليم الاختبار الآن", role: .destructive) {
                    finalizeExam()
                }
            } message: {
                let unanswered = config.questions.count - answers.count
                Text("أجبت على \(answers.count) من \(config.questions.count) سؤالاً. الأسئلة غير المجابة: \(unanswered)، والمؤشّرة للمراجعة: \(flaggedIds.count).")
            }
        }
        .studyAppearance()
        .environment(\.layoutDirection, .rightToLeft)
    }

    private var preExamBriefingView: some View {
        let trackColor = QiyasTheme.color(for: config.blueprint.track)
        return ScrollView {
            VStack(spacing: 18) {
                Image(systemName: "desktopcomputer")
                    .font(.system(size: 52))
                    .foregroundStyle(trackColor)
                    .padding(20)
                    .background(trackColor.opacity(0.12), in: Circle())
                    .padding(.top, 16)

                Text(config.blueprint.title)
                    .font(.title2.bold())
                    .foregroundStyle(QiyasTheme.textPrimary)
                    .multilineTextAlignment(.center)

                Text(config.blueprint.subtitle)
                    .font(.subheadline)
                    .foregroundStyle(QiyasTheme.textSecondary)
                    .multilineTextAlignment(.center)

                HStack(spacing: 10) {
                    MetricPillView(title: "عدد الأسئلة", value: "\(config.questions.count) سؤالاً", color: trackColor)
                    MetricPillView(title: "الزمن المحدد", value: "\(config.blueprint.durationMinutes) دقيقة", color: QiyasTheme.gold)
                    MetricPillView(title: "المسار", value: config.blueprint.track.shortTitle, color: QiyasTheme.purple)
                }

                VStack(alignment: .leading, spacing: 11) {
                    Text("تعليمات الاختبار المحاكي")
                        .font(.headline)
                        .foregroundStyle(QiyasTheme.textPrimary)
                    instructionRow(icon: "timer", text: "يبدأ العد التنازلي فور الضغط على زر البدء ويُسلَّم الاختبار تلقائياً عند انتهاء الوقت.")
                    instructionRow(icon: "flag.fill", text: "يمكنك تأشير أي سؤال صعب والعودة إليه عبر شبكة التنقل بين الأسئلة.")
                    instructionRow(icon: "chart.bar.xaxis", text: "ستحصل بعد التسليم على تقرير تحليلي مفصل لكل قسم مع شرح جميع الإجابات.")
                }
                .padding(16)
                .frame(maxWidth: .infinity, alignment: .leading)
                .calmCard(cornerRadius: 18)

                Button {
                    hasStarted = true
                } label: {
                    Label("ابدأ الاختبار الافتراضي الآن", systemImage: "play.fill")
                        .font(.headline.bold())
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 15)
                }
                .buttonStyle(.borderedProminent)
                .buttonBorderShape(.roundedRectangle(radius: 15))
                .tint(trackColor)
            }
            .padding(20)
        }
    }

    private func instructionRow(icon: String, text: String) -> some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: icon)
                .foregroundStyle(QiyasTheme.gold)
                .frame(width: 22)
            Text(text)
                .font(.subheadline)
                .foregroundStyle(QiyasTheme.textSecondary)
                .lineSpacing(3)
        }
    }

    @ViewBuilder
    private func activeExamBody(_ q: TrainingQuestion) -> some View {
        let isFlagged = flaggedIds.contains(q.id)
        let selected = answers[q.id]

        VStack(spacing: 0) {
            // Sticky calm exam timer & progress bar
            HStack {
                Text("سؤال \(currentIndex + 1) / \(config.questions.count)")
                    .font(.subheadline.bold())
                    .foregroundStyle(QiyasTheme.textPrimary)

                Spacer()

                Button {
                    if isFlagged { flaggedIds.remove(q.id) } else { flaggedIds.insert(q.id) }
                } label: {
                    Label(isFlagged ? "مؤشّر" : "تأشير", systemImage: isFlagged ? "flag.fill" : "flag")
                        .font(.caption.bold())
                        .foregroundStyle(isFlagged ? QiyasTheme.gold : QiyasTheme.textSecondary)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(QiyasTheme.bgCardElevated, in: Capsule())
                }

                Label(formatClock(remainingSeconds), systemImage: "timer")
                    .font(.subheadline.monospacedDigit().bold())
                    .foregroundStyle(remainingSeconds < 180 ? QiyasTheme.danger : QiyasTheme.quduratGreen)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(QiyasTheme.bgCardElevated, in: Capsule())
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .background(QiyasTheme.bgCard)
            .overlay(alignment: .bottom) {
                Rectangle().fill(QiyasTheme.borderSubtle).frame(height: 1)
            }

            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    HStack(spacing: 8) {
                        Text(q.section.title)
                            .font(.caption.bold())
                            .foregroundStyle(QiyasTheme.color(for: q.section))
                            .padding(.horizontal, 9)
                            .padding(.vertical, 4)
                            .background(QiyasTheme.color(for: q.section).opacity(0.13), in: Capsule())
                        Text(q.topic)
                            .font(.caption)
                            .foregroundStyle(QiyasTheme.textSecondary)
                    }

                    if let passage = q.passage, !passage.isEmpty {
                        Text(passage)
                            .font(.subheadline)
                            .foregroundStyle(QiyasTheme.textPrimary)
                            .lineSpacing(6)
                            .padding(14)
                            .calmCard(accent: QiyasTheme.gold, cornerRadius: 16)
                    }

                    if let a = q.comparisonA, let b = q.comparisonB {
                        HStack(spacing: 10) {
                            comparisonMiniBox(title: "القيمة الأولى", value: a, color: QiyasTheme.quduratGreen)
                            comparisonMiniBox(title: "القيمة الثانية", value: b, color: QiyasTheme.tahsiliBlue)
                        }
                    }

                    if let fig = q.figure {
                        QuestionFigureView(figure: fig)
                    }

                    Text(q.prompt)
                        .font(.title3.weight(.semibold))
                        .foregroundStyle(QiyasTheme.textPrimary)
                        .lineSpacing(7)
                        .padding(18)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .calmCard(cornerRadius: 18)

                    VStack(spacing: 10) {
                        ForEach(Array(q.options.enumerated()), id: \.offset) { idx, option in
                            let chosen = selected == idx
                            Button {
                                answers[q.id] = idx
                            } label: {
                                HStack(spacing: 12) {
                                    Text(QiyasTheme.arabicLetter(for: idx))
                                        .font(.subheadline.bold())
                                        .foregroundStyle(chosen ? .white : QiyasTheme.textPrimary)
                                        .frame(width: 34, height: 34)
                                        .background(chosen ? QiyasTheme.tahsiliBlue : QiyasTheme.bgCardElevated, in: Circle())
                                    Text(option)
                                        .font(.body)
                                        .foregroundStyle(QiyasTheme.textPrimary)
                                        .multilineTextAlignment(.leading)
                                    Spacer()
                                }
                                .padding(14)
                                .background(chosen ? QiyasTheme.tahsiliBlue.opacity(0.13) : QiyasTheme.bgCard, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                                        .stroke(chosen ? QiyasTheme.tahsiliBlue : QiyasTheme.borderSubtle, lineWidth: chosen ? 1.6 : 1)
                                )
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .padding(16)
            }

            // Bottom Navigation Bar
            HStack(spacing: 10) {
                Button {
                    if currentIndex > 0 { currentIndex -= 1 }
                } label: {
                    Label("السابق", systemImage: "chevron.right")
                        .font(.subheadline.bold())
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                }
                .buttonStyle(.bordered)
                .buttonBorderShape(.roundedRectangle(radius: 13))
                .disabled(currentIndex == 0)

                if currentIndex + 1 < config.questions.count {
                    Button {
                        currentIndex += 1
                    } label: {
                        Label("التالي", systemImage: "chevron.left")
                            .font(.subheadline.bold())
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                    }
                    .buttonStyle(.borderedProminent)
                    .buttonBorderShape(.roundedRectangle(radius: 13))
                    .tint(QiyasTheme.tahsiliBlue)
                } else {
                    Button {
                        showFinishConfirmation = true
                    } label: {
                        Label("تسليم الاختبار", systemImage: "checkmark.circle.fill")
                            .font(.subheadline.bold())
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                    }
                    .buttonStyle(.borderedProminent)
                    .buttonBorderShape(.roundedRectangle(radius: 13))
                    .tint(QiyasTheme.quduratGreen)
                }
            }
            .padding(14)
            .background(QiyasTheme.bgCard)
            .overlay(alignment: .top) {
                Rectangle().fill(QiyasTheme.borderSubtle).frame(height: 1)
            }
        }
    }

    private func comparisonMiniBox(title: String, value: String, color: Color) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.caption.bold())
                .foregroundStyle(color)
            Text(value)
                .font(.subheadline.bold())
                .foregroundStyle(QiyasTheme.textPrimary)
        }
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .calmCard(accent: color, cornerRadius: 14)
    }

    private var questionNavigatorSheet: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    Text("اختر رقم السؤال للانتقال السريع")
                        .font(.subheadline)
                        .foregroundStyle(QiyasTheme.textSecondary)

                    LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: 5), spacing: 10) {
                        ForEach(Array(config.questions.enumerated()), id: \.element.id) { idx, q in
                            let isCurrent = idx == currentIndex
                            let isAnswered = answers[q.id] != nil
                            let isFlagged = flaggedIds.contains(q.id)

                            Button {
                                currentIndex = idx
                                showNavigatorSheet = false
                            } label: {
                                ZStack(alignment: .topTrailing) {
                                    Text("\(idx + 1)")
                                        .font(.headline.bold())
                                        .foregroundStyle(isCurrent ? .white : QiyasTheme.textPrimary)
                                        .frame(maxWidth: .infinity, minHeight: 46)
                                        .background(
                                            isCurrent ? QiyasTheme.tahsiliBlue :
                                                (isAnswered ? QiyasTheme.quduratGreen.opacity(0.22) : QiyasTheme.bgCard),
                                            in: RoundedRectangle(cornerRadius: 12, style: .continuous)
                                        )
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                                .stroke(isCurrent ? QiyasTheme.tahsiliBlue : QiyasTheme.borderSubtle, lineWidth: 1)
                                        )
                                    if isFlagged {
                                        Circle()
                                            .fill(QiyasTheme.gold)
                                            .frame(width: 9, height: 9)
                                            .padding(5)
                                    }
                                }
                            }
                        }
                    }

                    Button {
                        showNavigatorSheet = false
                        showFinishConfirmation = true
                    } label: {
                        Text("إنهاء وتسليم الاختبار")
                            .font(.headline.bold())
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                    }
                    .buttonStyle(.borderedProminent)
                    .buttonBorderShape(.roundedRectangle(radius: 14))
                    .tint(QiyasTheme.quduratGreen)
                    .padding(.top, 12)
                }
                .padding(16)
            }
            .background(QiyasTheme.bgPrimary.ignoresSafeArea())
            .navigationTitle("خريطة الأسئلة")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("إغلاق") { showNavigatorSheet = false }
                }
            }
        }
        .studyAppearance()
        .environment(\.layoutDirection, .rightToLeft)
    }

    private var examResultReportView: some View {
        let pct = savedResult?.percentage ?? 0
        let correctCount = savedResult?.correctAnswers ?? 0
        let totalCount = config.questions.count
        let usedSecs = savedResult?.durationSecondsUsed ?? 0

        let filteredReviewQuestions = config.questions.filter { q in
            switch reviewFilter {
            case .all: return true
            case .wrongOnly: return answers[q.id] != q.correctIndex
            case .flaggedOnly: return flaggedIds.contains(q.id)
            }
        }

        return ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                VStack(spacing: 12) {
                    CalmCircularRingView(
                        progress: Double(pct) / 100.0,
                        color: pct >= 75 ? QiyasTheme.quduratGreen : QiyasTheme.gold,
                        size: 92,
                        lineWidth: 9,
                        centerText: "\(pct)٪"
                    )
                    Text("النتيجة التحليلية للاختبار الافتراضي")
                        .font(.title3.bold())
                        .foregroundStyle(QiyasTheme.textPrimary)
                    Text("التقدير التقريبي بأسلوب قياس: \(pct) من ١٠٠")
                        .font(.caption)
                        .foregroundStyle(QiyasTheme.textSecondary)
                }
                .frame(maxWidth: .infinity)
                .padding(18)
                .calmCard(cornerRadius: 20)

                HStack(spacing: 10) {
                    MetricPillView(title: "الصحيحة", value: "\(correctCount) / \(totalCount)", color: QiyasTheme.success)
                    MetricPillView(title: "الأخطاء", value: "\(totalCount - correctCount)", color: QiyasTheme.danger)
                    MetricPillView(title: "الزمن", value: formatClock(usedSecs), color: QiyasTheme.tahsiliBlue)
                }

                // Section Breakdown
                if let result = savedResult {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("تحليل الأداء حسب القسم")
                            .font(.headline)
                            .foregroundStyle(QiyasTheme.textPrimary)
                        ForEach(config.blueprint.sections) { sec in
                            if let summary = result.sectionScores[sec.rawValue] {
                                VStack(alignment: .leading, spacing: 5) {
                                    HStack {
                                        Text(sec.title)
                                            .font(.subheadline.bold())
                                            .foregroundStyle(QiyasTheme.textPrimary)
                                        Spacer()
                                        Text("\(summary.correct)/\(summary.total) (\(summary.percentage)٪)")
                                            .font(.caption.bold())
                                            .foregroundStyle(QiyasTheme.color(for: sec))
                                    }
                                    ProgressView(value: Double(summary.correct), total: Double(max(1, summary.total)))
                                        .tint(QiyasTheme.color(for: sec))
                                }
                            }
                        }
                    }
                    .padding(16)
                    .calmCard(cornerRadius: 18)
                }

                Picker("تصفية المراجعة", selection: $reviewFilter) {
                    ForEach(ReviewFilter.allCases) { f in
                        Text(f.rawValue).tag(f)
                    }
                }
                .pickerStyle(.segmented)

                ForEach(Array(filteredReviewQuestions.enumerated()), id: \.element.id) { idx, q in
                    let userIdx = answers[q.id]
                    let isCorrect = userIdx == q.correctIndex
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text("#\(idx + 1) • \(q.section.title)")
                                .font(.caption.bold())
                                .foregroundStyle(QiyasTheme.color(for: q.section))
                            Spacer()
                            Text(isCorrect ? "صحيح ✓" : (userIdx == nil ? "غير مجاب" : "خطأ ✗"))
                                .font(.caption.bold())
                                .foregroundStyle(isCorrect ? QiyasTheme.success : QiyasTheme.danger)
                        }
                        Text(q.prompt)
                            .font(.subheadline.bold())
                            .foregroundStyle(QiyasTheme.textPrimary)
                            .lineSpacing(4)
                        if let u = userIdx, u < q.options.count {
                            Text("إجابتك: \(q.options[u])")
                                .font(.caption)
                                .foregroundStyle(isCorrect ? QiyasTheme.success : QiyasTheme.danger)
                        }
                        Text("الإجابة الصحيحة: \(q.options[q.correctIndex])")
                            .font(.caption.bold())
                            .foregroundStyle(QiyasTheme.quduratGreen)
                        Text(q.explanation)
                            .font(.caption)
                            .foregroundStyle(QiyasTheme.textSecondary)
                            .lineSpacing(3)
                    }
                    .padding(14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .calmCard(cornerRadius: 16)
                }
            }
            .padding(16)
        }
    }

    private func finalizeExam() {
        var totalCorrect = 0
        var sectionDict: [String: (correct: Int, total: Int)] = [:]

        for q in config.questions {
            let userIdx = answers[q.id]
            let isCorrect = (userIdx == q.correctIndex)
            if isCorrect { totalCorrect += 1 }

            var secEntry = sectionDict[q.section.rawValue] ?? (0, 0)
            secEntry.total += 1
            if isCorrect { secEntry.correct += 1 }
            sectionDict[q.section.rawValue] = secEntry

            if userIdx != nil {
                progressStore.recordAnswer(question: q, isCorrect: isCorrect)
            }
        }

        var summaryMap: [String: SectionScoreSummary] = [:]
        for (key, val) in sectionDict {
            summaryMap[key] = SectionScoreSummary(correct: val.correct, total: val.total)
        }

        let usedSeconds = max(1, (config.blueprint.durationMinutes * 60) - remainingSeconds)
        let result = MockExamResult(
            id: UUID().uuidString,
            date: Date(),
            track: config.blueprint.track,
            examTitle: config.blueprint.title,
            totalQuestions: config.questions.count,
            correctAnswers: totalCorrect,
            durationSecondsUsed: usedSeconds,
            sectionScores: summaryMap
        )
        savedResult = result
        progressStore.recordMockResult(result)
        isFinished = true
    }

    private func formatClock(_ total: Int) -> String {
        let mins = total / 60
        let secs = total % 60
        return String(format: "%02d:%02d", mins, secs)
    }
}
