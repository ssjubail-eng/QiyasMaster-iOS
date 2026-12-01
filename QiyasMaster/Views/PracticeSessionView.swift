import SwiftUI

struct PracticeSessionView: View {
    let config: PracticeSessionConfig

    @EnvironmentObject private var progressStore: UserProgressStore
    @EnvironmentObject private var storeManager: StoreManager
    @Environment(\.dismiss) private var dismiss

    @State private var currentIndex: Int = 0
    @State private var selectedOptionIndex: Int? = nil
    @State private var isSubmitted: Bool = false
    @State private var sessionCorrectCount: Int = 0
    @State private var sessionAnsweredCount: Int = 0
    @State private var isFinished: Bool = false
    @State private var remainingSeconds: Int = 0
    @State private var totalElapsedSeconds: Int = 0
    @State private var showPassageExpanded: Bool = true
    @State private var showScratchpad: Bool = false
    @State private var showScientificCalculator: Bool = false
    @State private var showPaywallSheet: Bool = false
    @State private var endedDueToTrialLimit: Bool = false

    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    private var currentQuestion: TrainingQuestion? {
        guard currentIndex >= 0 && currentIndex < config.questions.count else { return nil }
        return config.questions[currentIndex]
    }

    var body: some View {
        NavigationStack {
            Group {
                if config.questions.isEmpty {
                    emptyQuestionsState
                } else if isFinished {
                    sessionSummaryView
                } else if let q = currentQuestion {
                    activeQuestionView(q)
                }
            }
            .background(CalmAmbientBackground(accent: QiyasTheme.color(for: config.track ?? .qudurat)))
            .navigationTitle(config.title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("إنهاء") {
                        dismiss()
                    }
                    .foregroundStyle(QiyasTheme.textSecondary)
                }
                if let q = currentQuestion, !isFinished {
                    ToolbarItemGroup(placement: .topBarTrailing) {
                        if q.section == .math || q.section == .physics {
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
                            progressStore.toggleBookmark(q.id)
                        } label: {
                            Image(systemName: progressStore.isBookmarked(q.id) ? "bookmark.fill" : "bookmark")
                                .foregroundStyle(progressStore.isBookmarked(q.id) ? QiyasTheme.gold : QiyasTheme.textSecondary)
                        }
                    }
                }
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
            .sheet(isPresented: $showPaywallSheet) {
                PaywallView(highlightTrack: config.track, trialEnded: endedDueToTrialLimit)
            }
            .onAppear {
                if config.mode == .intensiveTimed {
                    remainingSeconds = config.questions.count * config.secondsPerQuestion
                }
            }
            .onReceive(timer) { _ in
                guard !isFinished, !config.questions.isEmpty else { return }
                totalElapsedSeconds += 1
                if config.mode == .intensiveTimed {
                    if remainingSeconds > 0 {
                        remainingSeconds -= 1
                    } else {
                        isFinished = true
                    }
                }
            }
        }
        .studyAppearance()
        .environment(\.layoutDirection, .rightToLeft)
    }

    private var emptyQuestionsState: some View {
        VStack(spacing: 16) {
            Image(systemName: "checkmark.seal.fill")
                .font(.system(size: 56))
                .foregroundStyle(QiyasTheme.quduratGreen)
            Text("لا توجد أسئلة مطابقة حالياً")
                .font(.title3.bold())
                .foregroundStyle(QiyasTheme.textPrimary)
            Text("رائع! إما أنك أتقنت جميع الأسئلة في هذا القسم أو لم تحفظ أسئلة بعد.")
                .font(.subheadline)
                .foregroundStyle(QiyasTheme.textSecondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)
            Button("العودة") { dismiss() }
                .buttonStyle(.borderedProminent)
                .buttonBorderShape(.capsule)
                .tint(QiyasTheme.quduratGreen)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    @ViewBuilder
    private func activeQuestionView(_ q: TrainingQuestion) -> some View {
        let sectionColor = QiyasTheme.color(for: q.section)
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                topStatusBar(question: q, sectionColor: sectionColor)

                if let passage = q.passage, !passage.isEmpty {
                    passageCard(passage)
                }

                if let compA = q.comparisonA, let compB = q.comparisonB {
                    comparisonValuesCard(compA: compA, compB: compB)
                }

                if let fig = q.figure {
                    QuestionFigureView(figure: fig)
                }

                questionPromptCard(q)

                optionsListView(q)

                if isSubmitted {
                    explanationCard(q)
                }

                actionFooterButton(q)
            }
            .padding(16)
        }
    }

    private func topStatusBar(question: TrainingQuestion, sectionColor: Color) -> some View {
        VStack(spacing: 10) {
            HStack {
                Text("سؤال \(currentIndex + 1) من \(config.questions.count)")
                    .font(.subheadline.bold())
                    .foregroundStyle(QiyasTheme.textPrimary)
                Spacer()
                if config.mode == .intensiveTimed {
                    Label(formatClock(remainingSeconds), systemImage: "timer")
                        .font(.subheadline.monospacedDigit().bold())
                        .foregroundStyle(remainingSeconds < 45 ? QiyasTheme.danger : QiyasTheme.gold)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(QiyasTheme.bgCard, in: Capsule())
                        .overlay(Capsule().stroke(QiyasTheme.borderSubtle, lineWidth: 1))
                } else {
                    Label(formatClock(totalElapsedSeconds), systemImage: "clock")
                        .font(.caption.monospacedDigit())
                        .foregroundStyle(QiyasTheme.textSecondary)
                }
            }

            ProgressView(value: Double(currentIndex + 1), total: Double(max(1, config.questions.count)))
                .tint(sectionColor)

            HStack(spacing: 8) {
                Text(question.section.title)
                    .font(.caption.bold())
                    .foregroundStyle(sectionColor)
                    .padding(.horizontal, 9)
                    .padding(.vertical, 4)
                    .background(sectionColor.opacity(0.13), in: Capsule())

                Text(question.topic)
                    .font(.caption)
                    .foregroundStyle(QiyasTheme.textSecondary)
                    .padding(.horizontal, 9)
                    .padding(.vertical, 4)
                    .background(QiyasTheme.bgCardElevated, in: Capsule())

                Spacer()

                Text(question.difficulty.rawValue)
                    .font(.caption2.bold())
                    .foregroundStyle(Color(hex: question.difficulty.badgeColorHex))
                    .padding(.horizontal, 9)
                    .padding(.vertical, 4)
                    .background(Color(hex: question.difficulty.badgeColorHex).opacity(0.13), in: Capsule())
            }
        }
    }

    private func passageCard(_ passage: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Button {
                withAnimation { showPassageExpanded.toggle() }
            } label: {
                HStack {
                    Label("نص القراءة", systemImage: "doc.text.fill")
                        .font(.subheadline.bold())
                        .foregroundStyle(QiyasTheme.gold)
                    Spacer()
                    Image(systemName: showPassageExpanded ? "chevron.up" : "chevron.down")
                        .font(.caption)
                        .foregroundStyle(QiyasTheme.textSecondary)
                }
            }
            if showPassageExpanded {
                Text(passage)
                    .font(.subheadline)
                    .foregroundStyle(QiyasTheme.textPrimary)
                    .lineSpacing(6)
            }
        }
        .padding(14)
        .calmCard(accent: QiyasTheme.gold, cornerRadius: 18)
    }

    private func comparisonValuesCard(compA: String, compB: String) -> some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 6) {
                Text("القيمة الأولى")
                    .font(.caption.bold())
                    .foregroundStyle(QiyasTheme.quduratGreen)
                Text(compA)
                    .font(.subheadline.bold())
                    .foregroundStyle(QiyasTheme.textPrimary)
            }
            .padding(13)
            .frame(maxWidth: .infinity, alignment: .leading)
            .calmCard(accent: QiyasTheme.quduratGreen, cornerRadius: 16)

            VStack(alignment: .leading, spacing: 6) {
                Text("القيمة الثانية")
                    .font(.caption.bold())
                    .foregroundStyle(QiyasTheme.tahsiliBlue)
                Text(compB)
                    .font(.subheadline.bold())
                    .foregroundStyle(QiyasTheme.textPrimary)
            }
            .padding(13)
            .frame(maxWidth: .infinity, alignment: .leading)
            .calmCard(accent: QiyasTheme.tahsiliBlue, cornerRadius: 16)
        }
    }

    private func questionPromptCard(_ q: TrainingQuestion) -> some View {
        Text(q.prompt)
            .font(.title3.weight(.semibold))
            .foregroundStyle(QiyasTheme.textPrimary)
            .lineSpacing(7)
            .padding(18)
            .frame(maxWidth: .infinity, alignment: .leading)
            .calmCard(cornerRadius: 20)
    }

    private func optionsListView(_ q: TrainingQuestion) -> some View {
        VStack(spacing: 10) {
            ForEach(Array(q.options.enumerated()), id: \.offset) { idx, optionText in
                optionRowButton(question: q, idx: idx, text: optionText)
            }
        }
    }

    private func optionRowButton(question: TrainingQuestion, idx: Int, text: String) -> some View {
        let isSelected = selectedOptionIndex == idx
        let isCorrectOption = idx == question.correctIndex

        let bgColor: Color = {
            if !isSubmitted {
                return isSelected ? QiyasTheme.tahsiliBlue.opacity(0.13) : QiyasTheme.bgCard
            }
            if isCorrectOption { return QiyasTheme.success.opacity(0.14) }
            if isSelected && !isCorrectOption { return QiyasTheme.danger.opacity(0.14) }
            return QiyasTheme.bgCard
        }()

        let borderColor: Color = {
            if !isSubmitted {
                return isSelected ? QiyasTheme.tahsiliBlue : QiyasTheme.borderSubtle
            }
            if isCorrectOption { return QiyasTheme.success }
            if isSelected && !isCorrectOption { return QiyasTheme.danger }
            return QiyasTheme.borderSubtle
        }()

        let badgeBg: Color = {
            if !isSubmitted {
                return isSelected ? QiyasTheme.tahsiliBlue : QiyasTheme.bgCardElevated
            }
            if isCorrectOption { return QiyasTheme.success }
            if isSelected && !isCorrectOption { return QiyasTheme.danger }
            return QiyasTheme.bgCardElevated
        }()

        let badgeFg: Color = {
            if isSelected || (isSubmitted && isCorrectOption) { return .white }
            return QiyasTheme.textPrimary
        }()

        return Button {
            guard !isSubmitted else { return }
            selectedOptionIndex = idx
            if config.mode != .intensiveTimed {
                submitAnswer(for: question, chosen: idx)
            }
        } label: {
            HStack(spacing: 12) {
                Text(QiyasTheme.arabicLetter(for: idx))
                    .font(.subheadline.bold())
                    .foregroundStyle(badgeFg)
                    .frame(width: 34, height: 34)
                    .background(badgeBg, in: Circle())

                Text(text)
                    .font(.body)
                    .foregroundStyle(QiyasTheme.textPrimary)
                    .multilineTextAlignment(.leading)

                Spacer()

                if isSubmitted && isCorrectOption {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(QiyasTheme.success)
                } else if isSubmitted && isSelected && !isCorrectOption {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(QiyasTheme.danger)
                }
            }
            .padding(14)
            .background(bgColor, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .stroke(borderColor, lineWidth: isSelected || (isSubmitted && isCorrectOption) ? 1.6 : 1)
            )
        }
        .buttonStyle(.plain)
    }

    private func explanationCard(_ q: TrainingQuestion) -> some View {
        let wasRight = selectedOptionIndex == q.correctIndex
        let accent = wasRight ? QiyasTheme.success : QiyasTheme.danger

        return VStack(alignment: .leading, spacing: 10) {
            HStack {
                Label(wasRight ? "إجابة صحيحة! أحسنت" : "إجابة غير صحيحة", systemImage: wasRight ? "checkmark.seal.fill" : "exclamationmark.triangle.fill")
                    .font(.headline)
                    .foregroundStyle(accent)
            }

            Text(q.explanation)
                .font(.subheadline)
                .foregroundStyle(QiyasTheme.textPrimary)
                .lineSpacing(5)

            HStack(alignment: .top, spacing: 8) {
                Image(systemName: "lightbulb.fill")
                    .foregroundStyle(QiyasTheme.gold)
                Text("تكتيك الحل السريع: \(q.strategyTip)")
                    .font(.caption.weight(.medium))
                    .foregroundStyle(QiyasTheme.gold)
                    .lineSpacing(4)
            }
            .padding(11)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(QiyasTheme.gold.opacity(0.11), in: RoundedRectangle(cornerRadius: 12, style: .continuous))
        }
        .padding(15)
        .calmCard(accent: accent, cornerRadius: 18)
    }

    @ViewBuilder
    private func actionFooterButton(_ q: TrainingQuestion) -> some View {
        if !isSubmitted {
            Button {
                guard let chosen = selectedOptionIndex else { return }
                submitAnswer(for: q, chosen: chosen)
            } label: {
                Text("تأكيد الإجابة")
                    .font(.headline.bold())
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
            }
            .buttonStyle(.borderedProminent)
            .buttonBorderShape(.roundedRectangle(radius: 15))
            .tint(QiyasTheme.quduratGreen)
            .disabled(selectedOptionIndex == nil)
        } else {
            let trialExhaustedNow = !storeManager.isProUnlocked && !storeManager.canAccessQuestion(for: q.track)
            Button {
                moveToNextQuestion()
            } label: {
                Text(trialExhaustedNow
                     ? "إنهاء التجربة المجانية"
                     : (currentIndex + 1 < config.questions.count ? "السؤال التالي" : "عرض نتيجة التدريب"))
                    .font(.headline.bold())
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
            }
            .buttonStyle(.borderedProminent)
            .buttonBorderShape(.roundedRectangle(radius: 15))
            .tint(trialExhaustedNow ? QiyasTheme.gold : QiyasTheme.tahsiliBlue)
        }
    }

    private var sessionSummaryView: some View {
        let accuracy = sessionAnsweredCount > 0 ? Int((Double(sessionCorrectCount) / Double(sessionAnsweredCount) * 100.0).rounded()) : 0
        return ScrollView {
            VStack(spacing: 18) {
                CalmCircularRingView(
                    progress: Double(accuracy) / 100.0,
                    color: accuracy >= 75 ? QiyasTheme.success : QiyasTheme.gold,
                    size: 96,
                    lineWidth: 9,
                    centerText: "\(accuracy)٪"
                )
                .padding(.top, 20)

                Text("اكتملت جلسة التدريب!")
                    .font(.title2.bold())
                    .foregroundStyle(QiyasTheme.textPrimary)

                Text(config.title)
                    .font(.subheadline)
                    .foregroundStyle(QiyasTheme.textSecondary)

                HStack(spacing: 12) {
                    MetricPillView(title: "نسبة الإتقان", value: "\(accuracy)٪", color: accuracy >= 75 ? QiyasTheme.success : QiyasTheme.gold)
                    MetricPillView(title: "الإجابات الصحيحة", value: "\(sessionCorrectCount) / \(config.questions.count)", color: QiyasTheme.quduratGreen)
                    MetricPillView(title: "الزمن المستغرق", value: formatClock(totalElapsedSeconds), color: QiyasTheme.tahsiliBlue)
                }

                VStack(alignment: .leading, spacing: 8) {
                    Text("التوصية الذكية")
                        .font(.headline)
                        .foregroundStyle(QiyasTheme.textPrimary)
                    Text(accuracy >= 80
                         ? "أداء ممتاز! انتقل الآن إلى اختبار افتراضي محاكي لقياس سرعة الحل تحت الضغط الكامل."
                         : "تدرّب على الأسئلة التي أخطأت فيها من تبويب «مراجعة أخطائي» لرفع دقتك قبل الاختبار الفعلي.")
                    .font(.subheadline)
                    .foregroundStyle(QiyasTheme.textSecondary)
                    .lineSpacing(4)
                }
                .padding(16)
                .frame(maxWidth: .infinity, alignment: .leading)
                .calmCard(cornerRadius: 18)

                if !storeManager.isProUnlocked {
                    VStack(alignment: .leading, spacing: 10) {
                        HStack(spacing: 8) {
                            Image(systemName: "crown.fill")
                                .foregroundStyle(QiyasTheme.gold)
                            Text(endedDueToTrialLimit ? "أتممت الأسئلة الـ ٥ المجانية لهذا المسار!" : "افتح النسخة الكاملة مدى الحياة")
                                .font(.headline.bold())
                                .foregroundStyle(QiyasTheme.textPrimary)
                        }
                        Text("لإكمال جميع الأسئلة (\(QiyasQuestionBank.allQuestions.count)+ سؤالاً) والاختبارات الافتراضية ومراجعة الأخطاء، يمكنك الترقية بدفعة واحدة لمرة واحدة فقط.")
                            .font(.caption)
                            .foregroundStyle(QiyasTheme.textSecondary)
                            .lineSpacing(4)

                        Button {
                            showPaywallSheet = true
                        } label: {
                            Label("فتح جميع الخصائص مدى الحياة", systemImage: "lock.open.fill")
                                .font(.subheadline.bold())
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 12)
                        }
                        .buttonStyle(.borderedProminent)
                        .buttonBorderShape(.roundedRectangle(radius: 13))
                        .tint(QiyasTheme.gold)
                    }
                    .padding(16)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .calmCard(accent: QiyasTheme.gold, cornerRadius: 18)
                }

                Button("العودة للقسم") {
                    dismiss()
                }
                .font(.headline.bold())
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .buttonStyle(.borderedProminent)
                .buttonBorderShape(.roundedRectangle(radius: 15))
                .tint(QiyasTheme.quduratGreen)
            }
            .padding(20)
        }
    }

    private func submitAnswer(for q: TrainingQuestion, chosen: Int) {
        let isRight = (chosen == q.correctIndex)
        sessionAnsweredCount += 1
        if isRight { sessionCorrectCount += 1 }
        progressStore.recordAnswer(question: q, isCorrect: isRight)
        if !storeManager.isProUnlocked {
            storeManager.consumeFreeQuestion(for: q.track)
        }
        withAnimation(.easeInOut(duration: 0.2)) {
            isSubmitted = true
        }
    }

    private func moveToNextQuestion() {
        let activeTrack = currentQuestion?.track ?? config.track ?? .qudurat
        if !storeManager.isProUnlocked && !storeManager.canAccessQuestion(for: activeTrack) {
            endedDueToTrialLimit = true
            isFinished = true
            showPaywallSheet = true
            return
        }

        if currentIndex + 1 < config.questions.count {
            currentIndex += 1
            selectedOptionIndex = nil
            isSubmitted = false
        } else {
            isFinished = true
        }
    }

    private func formatClock(_ total: Int) -> String {
        let mins = total / 60
        let secs = total % 60
        return String(format: "%02d:%02d", mins, secs)
    }
}
