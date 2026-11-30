import SwiftUI

struct TrackHubView: View {
    let track: ExamTrack

    @EnvironmentObject private var progressStore: UserProgressStore
    @EnvironmentObject private var storeManager: StoreManager
    @Environment(\.horizontalSizeClass) private var hSize

    @State private var activePracticeSession: PracticeSessionConfig?
    @State private var activeMockSession: MockExamSessionConfig?
    @State private var selectedSectionForTopicSheet: ExamSection?
    @State private var showLawsSheet = false
    @State private var paywallTrigger: PaywallTrigger?

    private var trackColor: Color { QiyasTheme.color(for: track) }

    private var trackQuestions: [TrainingQuestion] {
        QiyasQuestionBank.questions(for: track)
    }

    private var trackMockBlueprints: [MockExamBlueprint] {
        QiyasQuestionBank.mockBlueprints.filter { $0.track == track }
    }

    private var trackLaws: [StudyLawCard] {
        QiyasQuestionBank.studyLaws.filter { $0.track == track }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    trackHeroHeader
                    if !storeManager.isProUnlocked {
                        trialBannerCard
                    }
                    intensiveModesSection
                    sectionsGridBlock
                    mockExamsSection
                    lawsBannerButton
                }
                .padding(16)
            }
            .background(CalmAmbientBackground(accent: trackColor))
            .navigationTitle(track.title)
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
            .sheet(item: $selectedSectionForTopicSheet) { section in
                TopicDrillPickerSheet(section: section) { sessionConfig in
                    selectedSectionForTopicSheet = nil
                    launchPracticeSession(
                        title: sessionConfig.title,
                        mode: sessionConfig.mode,
                        pool: sessionConfig.questions,
                        secondsPerQuestion: sessionConfig.secondsPerQuestion
                    )
                }
            }
            .sheet(isPresented: $showLawsSheet) {
                LawsReferenceSheet(track: track, laws: trackLaws)
            }
            .sheet(item: $paywallTrigger) { trigger in
                PaywallView(highlightTrack: trigger.track, trialEnded: trigger.trialEnded)
            }
        }
    }

    private var trackHeroHeader: some View {
        let accuracy = progressStore.accuracy(for: track)
        let answered = progressStore.answeredCount(for: track)
        let wrongCount = progressStore.wrongQuestions(for: track).count

        return VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 12) {
                Image(systemName: track.iconName)
                    .font(.title2.weight(.semibold))
                    .foregroundStyle(.white)
                    .frame(width: 52, height: 52)
                    .background(
                        LinearGradient(
                            colors: [trackColor, trackColor.opacity(0.78)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        in: RoundedRectangle(cornerRadius: 15, style: .continuous)
                    )

                VStack(alignment: .leading, spacing: 3) {
                    Text(track.title)
                        .font(.title3.bold())
                        .foregroundStyle(QiyasTheme.textPrimary)
                    Text(track.subtitle)
                        .font(.caption)
                        .foregroundStyle(QiyasTheme.textSecondary)
                }

                Spacer()

                CalmCircularRingView(
                    progress: Double(accuracy) / 100.0,
                    color: trackColor,
                    size: 50,
                    lineWidth: 5.5,
                    centerText: "\(accuracy)٪"
                )
            }

            Text(track.officialInfo)
                .font(.caption2.weight(.medium))
                .foregroundStyle(trackColor)
                .padding(.horizontal, 11)
                .padding(.vertical, 7)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(trackColor.opacity(0.11), in: RoundedRectangle(cornerRadius: 10, style: .continuous))

            HStack(spacing: 10) {
                MetricPillView(title: "نسبة الإتقان", value: "\(accuracy)٪", color: trackColor)
                MetricPillView(title: "تم حلّه", value: "\(answered) سؤالاً", color: QiyasTheme.textPrimary)
                MetricPillView(title: "بنك الأخطاء", value: "\(wrongCount)", color: wrongCount > 0 ? QiyasTheme.danger : QiyasTheme.success)
            }
        }
        .padding(16)
        .calmCard(accent: trackColor)
    }

    private var trialBannerCard: some View {
        let remaining = storeManager.remainingFreeQuestions(for: track)
        return HStack(spacing: 12) {
            Image(systemName: remaining > 0 ? "gift.fill" : "lock.fill")
                .font(.title3.weight(.semibold))
                .foregroundStyle(remaining > 0 ? QiyasTheme.gold : QiyasTheme.danger)
                .frame(width: 40, height: 40)
                .background((remaining > 0 ? QiyasTheme.gold : QiyasTheme.danger).opacity(0.14), in: RoundedRectangle(cornerRadius: 12, style: .continuous))

            VStack(alignment: .leading, spacing: 2) {
                Text(remaining > 0 ? "تجربة مجانية: متبقي \(remaining) من \(StoreManager.freeQuestionsPerTrack) أسئلة" : "انتهت الأسئلة المجانية لمسار \(track.shortTitle)")
                    .font(.subheadline.bold())
                    .foregroundStyle(QiyasTheme.textPrimary)
                Text("افتح النسخة الكاملة بدفعة واحدة مدى الحياة لإكمال جميع الخصائص")
                    .font(.caption2)
                    .foregroundStyle(QiyasTheme.textSecondary)
            }

            Spacer()

            Button("فتح الكل") {
                paywallTrigger = PaywallTrigger(track: track, trialEnded: remaining == 0)
            }
            .font(.caption.bold())
            .buttonStyle(.borderedProminent)
            .buttonBorderShape(.capsule)
            .tint(QiyasTheme.gold)
        }
        .padding(14)
        .calmCard(accent: QiyasTheme.gold, cornerRadius: 18)
    }

    private func launchPracticeSession(title: String, mode: TrainingMode, pool: [TrainingQuestion], secondsPerQuestion: Int) {
        if storeManager.isProUnlocked {
            activePracticeSession = PracticeSessionConfig(
                title: title,
                track: track,
                mode: mode,
                questions: pool,
                secondsPerQuestion: secondsPerQuestion
            )
            return
        }

        let remaining = storeManager.remainingFreeQuestions(for: track)
        guard remaining > 0 else {
            paywallTrigger = PaywallTrigger(track: track, trialEnded: true)
            return
        }

        let limitedPool = Array(pool.prefix(remaining))
        activePracticeSession = PracticeSessionConfig(
            title: "\(title) (تجربة)",
            track: track,
            mode: mode,
            questions: limitedPool,
            secondsPerQuestion: secondsPerQuestion
        )
    }

    private var intensiveModesSection: some View {
        let wrongList = progressStore.wrongQuestions(for: track)
        let bookmarkedList = progressStore.bookmarkedQuestions(for: track)

        return VStack(alignment: .leading, spacing: 10) {
            Text("التدريبات المكثفة والتمارين")
                .font(.headline.bold())
                .foregroundStyle(QiyasTheme.textPrimary)

            let cols = [GridItem(.flexible(), spacing: 10), GridItem(.flexible(), spacing: 10)]

            LazyVGrid(columns: cols, spacing: 10) {
                modeActionCard(
                    title: "تدريب مكثف بالوقت",
                    subtitle: storeManager.isProUnlocked ? "١٢ سؤالاً • ٤٥ ث/سؤال" : "تجربة مجانية • ٤٥ ث/سؤال",
                    icon: "flame.fill",
                    color: QiyasTheme.gold,
                    isLocked: !storeManager.isProUnlocked && storeManager.remainingFreeQuestions(for: track) == 0
                ) {
                    launchPracticeSession(
                        title: "تدريب مكثف: \(track.shortTitle)",
                        mode: .intensiveTimed,
                        pool: Array(trackQuestions.shuffled().prefix(12)),
                        secondsPerQuestion: 45
                    )
                }

                modeActionCard(
                    title: "تدريب شامل بالشرح",
                    subtitle: storeManager.isProUnlocked ? "جميع أقسام \(track.shortTitle)" : "تجربة مجانية بالشرح الفوري",
                    icon: "graduationcap.fill",
                    color: trackColor,
                    isLocked: !storeManager.isProUnlocked && storeManager.remainingFreeQuestions(for: track) == 0
                ) {
                    launchPracticeSession(
                        title: "تدريب شامل: \(track.shortTitle)",
                        mode: .tutor,
                        pool: trackQuestions.shuffled(),
                        secondsPerQuestion: 60
                    )
                }

                modeActionCard(
                    title: "مراجعة أخطائي",
                    subtitle: storeManager.isProUnlocked ? "\(wrongList.count) سؤالاً بحاجة لتكرار" : "ميزة النسخة الكاملة",
                    icon: "arrow.triangle.2.circlepath.circle.fill",
                    color: QiyasTheme.danger,
                    isLocked: !storeManager.isProUnlocked
                ) {
                    if storeManager.isProUnlocked {
                        activePracticeSession = PracticeSessionConfig(
                            title: "مراجعة أخطاء \(track.shortTitle)",
                            track: track,
                            mode: .mistakeReview,
                            questions: wrongList,
                            secondsPerQuestion: 60
                        )
                    } else {
                        paywallTrigger = PaywallTrigger(track: track, trialEnded: false)
                    }
                }

                modeActionCard(
                    title: "الأسئلة المحفوظة",
                    subtitle: storeManager.isProUnlocked ? "\(bookmarkedList.count) سؤالاً في المفضلة" : "ميزة النسخة الكاملة",
                    icon: "bookmark.fill",
                    color: QiyasTheme.purple,
                    isLocked: !storeManager.isProUnlocked
                ) {
                    if storeManager.isProUnlocked {
                        activePracticeSession = PracticeSessionConfig(
                            title: "محفوظات \(track.shortTitle)",
                            track: track,
                            mode: .bookmarked,
                            questions: bookmarkedList,
                            secondsPerQuestion: 60
                        )
                    } else {
                        paywallTrigger = PaywallTrigger(track: track, trialEnded: false)
                    }
                }
            }
        }
    }

    private func modeActionCard(title: String, subtitle: String, icon: String, color: Color, isLocked: Bool = false, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 9) {
                HStack {
                    Image(systemName: icon)
                        .font(.title3.weight(.semibold))
                        .foregroundStyle(color)
                        .frame(width: 38, height: 38)
                        .background(color.opacity(0.13), in: RoundedRectangle(cornerRadius: 11, style: .continuous))
                    Spacer()
                    if isLocked {
                        Image(systemName: "lock.fill")
                            .font(.caption)
                            .foregroundStyle(QiyasTheme.gold)
                    }
                }

                Text(title)
                    .font(.subheadline.bold())
                    .foregroundStyle(QiyasTheme.textPrimary)
                    .lineLimit(1)
                Text(subtitle)
                    .font(.caption2)
                    .foregroundStyle(QiyasTheme.textSecondary)
                    .lineLimit(1)
            }
            .padding(14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .calmCard(accent: color, cornerRadius: 18)
        }
        .buttonStyle(.plain)
    }

    private var sectionsGridBlock: some View {
        let cols = hSize == .regular
            ? [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)]
            : [GridItem(.flexible())]

        return VStack(alignment: .leading, spacing: 10) {
            Text("أقسام \(track.shortTitle) (تدريب مخصص حسب الموضوع)")
                .font(.headline.bold())
                .foregroundStyle(QiyasTheme.textPrimary)

            LazyVGrid(columns: cols, spacing: 12) {
                ForEach(track.sections) { section in
                    sectionCard(section)
                }
            }
        }
    }

    private func sectionCard(_ section: ExamSection) -> some View {
        let color = QiyasTheme.color(for: section)
        let stat = progressStore.stat(for: section)
        let count = QiyasQuestionBank.questions(for: section).count

        return VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 12) {
                Image(systemName: section.iconName)
                    .font(.title3.weight(.semibold))
                    .foregroundStyle(color)
                    .frame(width: 44, height: 44)
                    .background(color.opacity(0.13), in: RoundedRectangle(cornerRadius: 13, style: .continuous))

                VStack(alignment: .leading, spacing: 2) {
                    Text(section.title)
                        .font(.headline.bold())
                        .foregroundStyle(QiyasTheme.textPrimary)
                    Text(section.subtitle)
                        .font(.caption2)
                        .foregroundStyle(QiyasTheme.textSecondary)
                        .lineLimit(2)
                }

                Spacer()

                Text("\(stat.accuracy)٪")
                    .font(.subheadline.bold())
                    .foregroundStyle(color)
                    .padding(.horizontal, 9)
                    .padding(.vertical, 4)
                    .background(color.opacity(0.12), in: Capsule())
            }

            ProgressView(value: Double(stat.accuracy), total: 100.0)
                .tint(color)

            HStack(spacing: 10) {
                Button {
                    if storeManager.isProUnlocked || storeManager.remainingFreeQuestions(for: track) > 0 {
                        selectedSectionForTopicSheet = section
                    } else {
                        paywallTrigger = PaywallTrigger(track: track, trialEnded: true)
                    }
                } label: {
                    Label("تخصيص الموضوع (\(count))", systemImage: "slider.horizontal.3")
                        .font(.caption.bold())
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 9)
                }
                .buttonStyle(.bordered)
                .buttonBorderShape(.roundedRectangle(radius: 12))
                .tint(color)

                Button {
                    launchPracticeSession(
                        title: "تمرين \(section.title)",
                        mode: .tutor,
                        pool: Array(QiyasQuestionBank.questions(for: section).shuffled().prefix(10)),
                        secondsPerQuestion: 50
                    )
                } label: {
                    Label("تمرين سريع", systemImage: "bolt.fill")
                        .font(.caption.bold())
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 9)
                }
                .buttonStyle(.borderedProminent)
                .buttonBorderShape(.roundedRectangle(radius: 12))
                .tint(color)
            }
        }
        .padding(14)
        .calmCard(cornerRadius: 20)
    }

    private var mockExamsSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("الاختبارات الافتراضية لـ\(track.shortTitle)")
                .font(.headline.bold())
                .foregroundStyle(QiyasTheme.textPrimary)

            ForEach(trackMockBlueprints) { bp in
                HStack(spacing: 12) {
                    VStack(alignment: .leading, spacing: 6) {
                        HStack(spacing: 6) {
                            Text(bp.badgeText)
                                .font(.caption2.bold())
                                .foregroundStyle(.white)
                                .padding(.horizontal, 9)
                                .padding(.vertical, 3)
                                .background(QiyasTheme.gold, in: Capsule())
                            Text("\(bp.questionCount) سؤال • \(bp.durationMinutes) د")
                                .font(.caption2)
                                .foregroundStyle(QiyasTheme.textSecondary)
                        }
                        Text(bp.title)
                            .font(.subheadline.bold())
                            .foregroundStyle(QiyasTheme.textPrimary)
                        Text(bp.subtitle)
                            .font(.caption)
                            .foregroundStyle(QiyasTheme.textSecondary)
                            .lineLimit(2)
                    }
                    Spacer()
                    Button {
                        if storeManager.isProUnlocked {
                            let qs = QiyasQuestionBank.buildMockQuestions(for: bp)
                            activeMockSession = MockExamSessionConfig(blueprint: bp, questions: qs)
                        } else {
                            paywallTrigger = PaywallTrigger(track: track, trialEnded: false)
                        }
                    } label: {
                        HStack(spacing: 4) {
                            if !storeManager.isProUnlocked {
                                Image(systemName: "lock.fill")
                                    .font(.caption2)
                            }
                            Text(storeManager.isProUnlocked ? "ابدأ" : "افتح")
                        }
                        .font(.subheadline.bold())
                        .padding(.horizontal, 16)
                        .padding(.vertical, 9)
                    }
                    .buttonStyle(.borderedProminent)
                    .buttonBorderShape(.capsule)
                    .tint(storeManager.isProUnlocked ? trackColor : QiyasTheme.gold)
                }
                .padding(14)
                .calmCard(cornerRadius: 18)
            }
        }
    }

    private var lawsBannerButton: some View {
        Button {
            if storeManager.isProUnlocked {
                showLawsSheet = true
            } else {
                paywallTrigger = PaywallTrigger(track: track, trialEnded: false)
            }
        } label: {
            HStack(spacing: 12) {
                Image(systemName: "books.vertical.fill")
                    .font(.title3)
                    .foregroundStyle(QiyasTheme.gold)
                    .frame(width: 44, height: 44)
                    .background(QiyasTheme.gold.opacity(0.14), in: RoundedRectangle(cornerRadius: 12, style: .continuous))
                VStack(alignment: .leading, spacing: 2) {
                    Text("ملخص القوانين واستراتيجيات الحل السريع")
                        .font(.subheadline.bold())
                        .foregroundStyle(QiyasTheme.textPrimary)
                    Text(storeManager.isProUnlocked
                         ? "أهم \(trackLaws.count) قاعدة وتكتيك مجرّب لرفع درجتك في \(track.shortTitle)"
                         : "متاح في النسخة الكاملة • \(trackLaws.count) قاعدة وتكتيك")
                        .font(.caption)
                        .foregroundStyle(QiyasTheme.textSecondary)
                }
                Spacer()
                Image(systemName: storeManager.isProUnlocked ? "chevron.left" : "lock.fill")
                    .foregroundStyle(storeManager.isProUnlocked ? QiyasTheme.textSecondary : QiyasTheme.gold)
            }
            .padding(14)
            .calmCard(accent: QiyasTheme.gold, cornerRadius: 18)
        }
        .buttonStyle(.plain)
    }
}

private struct TopicDrillPickerSheet: View {
    let section: ExamSection
    let onStart: (PracticeSessionConfig) -> Void

    @Environment(\.dismiss) private var dismiss
    @State private var selectedTopic: String = "الكل"
    @State private var selectedDifficulty: QuestionDifficulty? = nil
    @State private var isTimedMode: Bool = false

    private var topics: [String] {
        ["الكل"] + QiyasQuestionBank.topics(for: section)
    }

    private var matchingQuestions: [TrainingQuestion] {
        QiyasQuestionBank.questions(for: section, topic: selectedTopic, difficulty: selectedDifficulty)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("الموضوع") {
                    Picker("اختر الموضوع", selection: $selectedTopic) {
                        ForEach(topics, id: \.self) { t in
                            Text(t).tag(t)
                        }
                    }
                    .pickerStyle(.inline)
                }

                Section("مستوى الصعوبة") {
                    Picker("المستوى", selection: $selectedDifficulty) {
                        Text("جميع المستويات").tag(Optional<QuestionDifficulty>.none)
                        ForEach(QuestionDifficulty.allCases) { diff in
                            Text(diff.rawValue).tag(Optional(diff))
                        }
                    }
                }

                Section("نمط التمرين") {
                    Toggle("تفعيل المؤقت المكثف (٤٥ ثانية/سؤال)", isOn: $isTimedMode)
                        .tint(QiyasTheme.color(for: section))
                }

                Section {
                    Button {
                        let config = PracticeSessionConfig(
                            title: "\(section.title) - \(selectedTopic)",
                            track: section.track,
                            mode: isTimedMode ? .intensiveTimed : .tutor,
                            questions: matchingQuestions.shuffled(),
                            secondsPerQuestion: 45
                        )
                        onStart(config)
                    } label: {
                        Text("بدء التدريب (\(matchingQuestions.count) سؤال)")
                            .font(.headline.bold())
                            .frame(maxWidth: .infinity)
                    }
                    .disabled(matchingQuestions.isEmpty)
                }
            }
            .scrollContentBackground(.hidden)
            .background(QiyasTheme.bgPrimary)
            .navigationTitle("تخصيص \(section.title)")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("إغلاق") { dismiss() }
                }
            }
        }
        .studyAppearance()
        .environment(\.layoutDirection, .rightToLeft)
    }
}

private struct LawsReferenceSheet: View {
    let track: ExamTrack
    let laws: [StudyLawCard]
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 12) {
                    ForEach(laws) { card in
                        let secColor = QiyasTheme.color(for: card.section)
                        VStack(alignment: .leading, spacing: 9) {
                            HStack {
                                Text(card.section.title)
                                    .font(.caption.bold())
                                    .foregroundStyle(secColor)
                                    .padding(.horizontal, 9)
                                    .padding(.vertical, 4)
                                    .background(secColor.opacity(0.14), in: Capsule())
                                Spacer()
                            }
                            Text(card.title)
                                .font(.headline)
                                .foregroundStyle(QiyasTheme.textPrimary)
                            Text(card.formulaOrRule)
                                .font(.subheadline.bold())
                                .foregroundStyle(QiyasTheme.gold)
                                .padding(11)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(QiyasTheme.bgCardElevated, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
                            Text("مثال تطبيقي: \(card.example)")
                                .font(.caption)
                                .foregroundStyle(QiyasTheme.textSecondary)
                                .lineSpacing(4)
                        }
                        .padding(14)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .calmCard(cornerRadius: 18)
                    }
                }
                .padding(16)
            }
            .background(CalmAmbientBackground(accent: QiyasTheme.color(for: track)))
            .navigationTitle("قوانين واستراتيجيات \(track.shortTitle)")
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
}
