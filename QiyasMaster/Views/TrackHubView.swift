import SwiftUI

struct TrackHubView: View {
    let track: ExamTrack

    @EnvironmentObject private var progressStore: UserProgressStore
    @Environment(\.horizontalSizeClass) private var hSize

    @State private var activePracticeSession: PracticeSessionConfig?
    @State private var activeMockSession: MockExamSessionConfig?
    @State private var selectedSectionForTopicSheet: ExamSection?
    @State private var showLawsSheet = false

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
                    activePracticeSession = sessionConfig
                }
            }
            .sheet(isPresented: $showLawsSheet) {
                LawsReferenceSheet(track: track, laws: trackLaws)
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
                    subtitle: "١٢ سؤالاً • ٤٥ ث/سؤال",
                    icon: "flame.fill",
                    color: QiyasTheme.gold
                ) {
                    activePracticeSession = PracticeSessionConfig(
                        title: "تدريب مكثف: \(track.shortTitle)",
                        track: track,
                        mode: .intensiveTimed,
                        questions: Array(trackQuestions.shuffled().prefix(12)),
                        secondsPerQuestion: 45
                    )
                }

                modeActionCard(
                    title: "تدريب شامل بالشرح",
                    subtitle: "جميع أقسام \(track.shortTitle)",
                    icon: "graduationcap.fill",
                    color: trackColor
                ) {
                    activePracticeSession = PracticeSessionConfig(
                        title: "تدريب شامل: \(track.shortTitle)",
                        track: track,
                        mode: .tutor,
                        questions: trackQuestions.shuffled(),
                        secondsPerQuestion: 60
                    )
                }

                modeActionCard(
                    title: "مراجعة أخطائي",
                    subtitle: "\(wrongList.count) سؤالاً بحاجة لتكرار",
                    icon: "arrow.triangle.2.circlepath.circle.fill",
                    color: QiyasTheme.danger
                ) {
                    activePracticeSession = PracticeSessionConfig(
                        title: "مراجعة أخطاء \(track.shortTitle)",
                        track: track,
                        mode: .mistakeReview,
                        questions: wrongList,
                        secondsPerQuestion: 60
                    )
                }

                modeActionCard(
                    title: "الأسئلة المحفوظة",
                    subtitle: "\(bookmarkedList.count) سؤالاً في المفضلة",
                    icon: "bookmark.fill",
                    color: QiyasTheme.purple
                ) {
                    activePracticeSession = PracticeSessionConfig(
                        title: "محفوظات \(track.shortTitle)",
                        track: track,
                        mode: .bookmarked,
                        questions: bookmarkedList,
                        secondsPerQuestion: 60
                    )
                }
            }
        }
    }

    private func modeActionCard(title: String, subtitle: String, icon: String, color: Color, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 9) {
                Image(systemName: icon)
                    .font(.title3.weight(.semibold))
                    .foregroundStyle(color)
                    .frame(width: 38, height: 38)
                    .background(color.opacity(0.13), in: RoundedRectangle(cornerRadius: 11, style: .continuous))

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
                    selectedSectionForTopicSheet = section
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
                    let qs = Array(QiyasQuestionBank.questions(for: section).shuffled().prefix(10))
                    activePracticeSession = PracticeSessionConfig(
                        title: "تمرين \(section.title)",
                        track: track,
                        mode: .tutor,
                        questions: qs,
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
                        let qs = QiyasQuestionBank.buildMockQuestions(for: bp)
                        activeMockSession = MockExamSessionConfig(blueprint: bp, questions: qs)
                    } label: {
                        Text("ابدأ")
                            .font(.subheadline.bold())
                            .padding(.horizontal, 16)
                            .padding(.vertical, 9)
                    }
                    .buttonStyle(.borderedProminent)
                    .buttonBorderShape(.capsule)
                    .tint(trackColor)
                }
                .padding(14)
                .calmCard(cornerRadius: 18)
            }
        }
    }

    private var lawsBannerButton: some View {
        Button {
            showLawsSheet = true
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
                    Text("أهم \(trackLaws.count) قاعدة وتكتيك مجرّب لرفع درجتك في \(track.shortTitle)")
                        .font(.caption)
                        .foregroundStyle(QiyasTheme.textSecondary)
                }
                Spacer()
                Image(systemName: "chevron.left")
                    .foregroundStyle(QiyasTheme.textSecondary)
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
