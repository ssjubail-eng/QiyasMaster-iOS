import Foundation
import SwiftUI

@MainActor
final class UserProgressStore: ObservableObject {
    private let storageKey = "qiyas_master_progress_v1"

    struct PersistedState: Codable {
        var sectionStats: [String: SectionProgressStat] = [:]
        var wrongQuestionIds: [String] = []
        var bookmarkedIds: [String] = []
        var masteredIds: [String] = []
        var mockResults: [MockExamResult] = []
        var dailyGoal: Int = 20
        var todayAnswered: Int = 0
        var lastActiveDayKey: String = ""
        var streakDays: Int = 1
    }

    @Published private(set) var state: PersistedState = PersistedState()

    init() {
        load()
        refreshDailyCountersIfNeeded()
    }

    var totalAnswered: Int {
        state.sectionStats.values.reduce(0) { $0 + $1.answered }
    }

    var totalCorrect: Int {
        state.sectionStats.values.reduce(0) { $0 + $1.correct }
    }

    var overallAccuracy: Int {
        guard totalAnswered > 0 else { return 0 }
        return Int((Double(totalCorrect) / Double(totalAnswered) * 100.0).rounded())
    }

    func stat(for section: ExamSection) -> SectionProgressStat {
        state.sectionStats[section.rawValue] ?? SectionProgressStat()
    }

    func accuracy(for track: ExamTrack) -> Int {
        let stats = track.sections.map { stat(for: $0) }
        let answered = stats.reduce(0) { $0 + $1.answered }
        let correct = stats.reduce(0) { $0 + $1.correct }
        guard answered > 0 else { return 0 }
        return Int((Double(correct) / Double(answered) * 100.0).rounded())
    }

    func answeredCount(for track: ExamTrack) -> Int {
        track.sections.reduce(0) { $0 + stat(for: $1).answered }
    }

    func wrongQuestions(for track: ExamTrack? = nil) -> [TrainingQuestion] {
        let wrongSet = Set(state.wrongQuestionIds)
        return QiyasQuestionBank.allQuestions.filter { q in
            wrongSet.contains(q.id) && (track == nil || q.track == track)
        }
    }

    func bookmarkedQuestions(for track: ExamTrack? = nil) -> [TrainingQuestion] {
        let bmSet = Set(state.bookmarkedIds)
        return QiyasQuestionBank.allQuestions.filter { q in
            bmSet.contains(q.id) && (track == nil || q.track == track)
        }
    }

    func isBookmarked(_ questionId: String) -> Bool {
        state.bookmarkedIds.contains(questionId)
    }

    func toggleBookmark(_ questionId: String) {
        if let idx = state.bookmarkedIds.firstIndex(of: questionId) {
            state.bookmarkedIds.remove(at: idx)
        } else {
            state.bookmarkedIds.insert(questionId, at: 0)
        }
        save()
    }

    func recordAnswer(question: TrainingQuestion, isCorrect: Bool) {
        refreshDailyCountersIfNeeded()

        var currentStat = state.sectionStats[question.section.rawValue] ?? SectionProgressStat()
        currentStat.answered += 1
        if isCorrect {
            currentStat.correct += 1
        }
        state.sectionStats[question.section.rawValue] = currentStat
        state.todayAnswered += 1

        if isCorrect {
            state.wrongQuestionIds.removeAll { $0 == question.id }
            if !state.masteredIds.contains(question.id) {
                state.masteredIds.append(question.id)
            }
        } else {
            if !state.wrongQuestionIds.contains(question.id) {
                state.wrongQuestionIds.insert(question.id, at: 0)
            }
            state.masteredIds.removeAll { $0 == question.id }
        }

        save()
    }

    func recordMockResult(_ result: MockExamResult) {
        state.mockResults.insert(result, at: 0)
        if state.mockResults.count > 40 {
            state.mockResults = Array(state.mockResults.prefix(40))
        }
        save()
    }

    func mockResults(for track: ExamTrack) -> [MockExamResult] {
        state.mockResults.filter { $0.track == track }
    }

    func updateDailyGoal(_ newGoal: Int) {
        state.dailyGoal = max(5, min(100, newGoal))
        save()
    }

    func resetProgress(for track: ExamTrack) {
        for section in track.sections {
            state.sectionStats.removeValue(forKey: section.rawValue)
        }
        let trackIds = Set(QiyasQuestionBank.questions(for: track).map(\.id))
        state.wrongQuestionIds.removeAll { trackIds.contains($0) }
        state.bookmarkedIds.removeAll { trackIds.contains($0) }
        state.masteredIds.removeAll { trackIds.contains($0) }
        state.mockResults.removeAll { $0.track == track }
        save()
    }

    func resetAllProgress() {
        state = PersistedState()
        state.lastActiveDayKey = Self.dayKey(for: Date())
        save()
    }

    private func refreshDailyCountersIfNeeded() {
        let todayKey = Self.dayKey(for: Date())
        if state.lastActiveDayKey.isEmpty {
            state.lastActiveDayKey = todayKey
            state.streakDays = 1
            save()
            return
        }
        if state.lastActiveDayKey != todayKey {
            if let yesterday = Calendar.current.date(byAdding: .day, value: -1, to: Date()),
               Self.dayKey(for: yesterday) == state.lastActiveDayKey {
                state.streakDays += 1
            } else {
                state.streakDays = 1
            }
            state.todayAnswered = 0
            state.lastActiveDayKey = todayKey
            save()
        }
    }

    private static func dayKey(for date: Date) -> String {
        let f = DateFormatter()
        f.calendar = Calendar(identifier: .gregorian)
        f.dateFormat = "yyyy-MM-dd"
        return f.string(from: date)
    }

    private func load() {
        guard let data = UserDefaults.standard.data(forKey: storageKey),
              let decoded = try? JSONDecoder().decode(PersistedState.self, from: data) else {
            return
        }
        state = decoded
    }

    private func save() {
        guard let data = try? JSONEncoder().encode(state) else { return }
        UserDefaults.standard.set(data, forKey: storageKey)
    }
}
