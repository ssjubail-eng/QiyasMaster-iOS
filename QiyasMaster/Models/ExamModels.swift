import Foundation
import SwiftUI

enum ExamTrack: String, CaseIterable, Identifiable, Codable {
    case qudurat
    case tahsili

    var id: String { rawValue }

    var title: String {
        switch self {
        case .qudurat: return "اختبار القدرات العامة"
        case .tahsili: return "الاختبار التحصيلي"
        }
    }

    var shortTitle: String {
        switch self {
        case .qudurat: return "القدرات"
        case .tahsili: return "التحصيلي"
        }
    }

    var subtitle: String {
        switch self {
        case .qudurat: return "القسم الكمي واللفظي • قياس المهارات التحليلية والاستنتاجية"
        case .tahsili: return "الرياضيات، الفيزياء، الكيمياء، الأحياء • قياس التحصيل العلمي"
        }
    }

    var officialInfo: String {
        switch self {
        case .qudurat: return "تدريب محاكي لاختبار القدرات • ١٢٠ سؤالاً • ٥ أقسام • ساعتان وخمس دقائق"
        case .tahsili: return "تدريب محاكي للاختبار التحصيلي • ١١٠ أسئلة • ٤ مواد علمية • ساعتان"
        }
    }

    var iconName: String {
        switch self {
        case .qudurat: return "brain.head.profile"
        case .tahsili: return "atom"
        }
    }

    var accentColorHex: String {
        switch self {
        case .qudurat: return "1E826C"
        case .tahsili: return "2F669E"
        }
    }

    var sections: [ExamSection] {
        ExamSection.allCases.filter { $0.track == self }
    }
}

enum ExamSection: String, CaseIterable, Identifiable, Codable {
    // القدرات
    case quant
    case verbal
    // التحصيلي
    case math
    case physics
    case chemistry
    case biology

    var id: String { rawValue }

    var track: ExamTrack {
        switch self {
        case .quant, .verbal: return .qudurat
        case .math, .physics, .chemistry, .biology: return .tahsili
        }
    }

    var title: String {
        switch self {
        case .quant: return "القسم الكمي"
        case .verbal: return "القسم اللفظي"
        case .math: return "الرياضيات"
        case .physics: return "الفيزياء"
        case .chemistry: return "الكيمياء"
        case .biology: return "الأحياء"
        }
    }

    var subtitle: String {
        switch self {
        case .quant: return "الجبر، الهندسة، النسب، الإحصاء، المقارنات"
        case .verbal: return "التناظر اللفظي، إكمال الجمل، الخطأ السياقي، استيعاب المقروء"
        case .math: return "الدوال، التفاضل والتكامل، المثلثات، المصفوفات"
        case .physics: return "الميكانيكا، الكهرباء، البصريات، الفيزياء الحديثة"
        case .chemistry: return "الحساب الكيميائي، العضوية، الاتزان، الأحماض والقواعد"
        case .biology: return "الخلية، الوراثة DNA، أجهزة الجسم، البيئة"
        }
    }

    var iconName: String {
        switch self {
        case .quant: return "function"
        case .verbal: return "text.book.closed.fill"
        case .math: return "sum"
        case .physics: return "bolt.circle.fill"
        case .chemistry: return "flask.fill"
        case .biology: return "leaf.circle.fill"
        }
    }

    var colorHex: String {
        switch self {
        case .quant: return "1E826C"
        case .verbal: return "C4841D"
        case .math: return "2F669E"
        case .physics: return "6B5B9E"
        case .chemistry: return "B8567E"
        case .biology: return "2E8B63"
        }
    }
}

enum QuestionDifficulty: String, CaseIterable, Identifiable, Codable {
    case foundation = "تأسيسي"
    case standard = "مستوى قياس"
    case advanced = "تحدي متقدم"

    var id: String { rawValue }

    var badgeColorHex: String {
        switch self {
        case .foundation: return "2E8B63"
        case .standard: return "2F669E"
        case .advanced: return "C95656"
        }
    }
}

enum QuestionFigureType: String, Codable, Hashable {
    case rightTriangle
    case circleRadius
    case shadedRectangleTriangle
    case supplementaryAngles
    case parallelLinesAngle
    case regularHexagon
    case coordinateParabola
    case coordinateLineSlope
}

struct QuestionFigure: Codable, Hashable {
    let type: QuestionFigureType
    let labels: [String]
}

struct TrainingQuestion: Identifiable, Codable, Hashable {
    let id: String
    let track: ExamTrack
    let section: ExamSection
    let topic: String
    let difficulty: QuestionDifficulty
    let passage: String?
    let comparisonA: String?
    let comparisonB: String?
    let figure: QuestionFigure?
    let prompt: String
    let options: [String]
    let correctIndex: Int
    let explanation: String
    let strategyTip: String

    init(
        id: String,
        track: ExamTrack,
        section: ExamSection,
        topic: String,
        difficulty: QuestionDifficulty = .standard,
        passage: String? = nil,
        comparisonA: String? = nil,
        comparisonB: String? = nil,
        figure: QuestionFigure? = nil,
        prompt: String,
        options: [String],
        correctIndex: Int,
        explanation: String,
        strategyTip: String
    ) {
        self.id = id
        self.track = track
        self.section = section
        self.topic = topic
        self.difficulty = difficulty
        self.passage = passage
        self.comparisonA = comparisonA
        self.comparisonB = comparisonB
        self.figure = figure
        self.prompt = prompt
        self.options = options
        self.correctIndex = correctIndex
        self.explanation = explanation
        self.strategyTip = strategyTip
    }
}

enum TrainingMode: String, Identifiable {
    case tutor
    case intensiveTimed
    case mistakeReview
    case bookmarked

    var id: String { rawValue }

    var title: String {
        switch self {
        case .tutor: return "تدريب حر مع الشرح الفوري"
        case .intensiveTimed: return "تدريب مكثف بالوقت"
        case .mistakeReview: return "مراجعة الأخطاء"
        case .bookmarked: return "الأسئلة المحفوظة"
        }
    }

    var description: String {
        switch self {
        case .tutor: return "حل بدون ضغط وقت مع إظهار الشرح والقانون فور اختيار الإجابة"
        case .intensiveTimed: return "تحدي سرعة بمؤقت ذكي لرفع سرعة البديهة تحت ضغط الاختبار"
        case .mistakeReview: return "ركّز على الأسئلة التي أخطأت فيها سابقاً حتى تتقنها تماماً"
        case .bookmarked: return "مراجعة الأسئلة المهمة التي قمت بحفظها للعودة السريعة"
        }
    }

    var iconName: String {
        switch self {
        case .tutor: return "graduationcap.fill"
        case .intensiveTimed: return "flame.fill"
        case .mistakeReview: return "arrow.triangle.2.circlepath.circle.fill"
        case .bookmarked: return "bookmark.fill"
        }
    }
}

struct MockExamBlueprint: Identifiable, Hashable {
    let id: String
    let track: ExamTrack
    let title: String
    let subtitle: String
    let sections: [ExamSection]
    let questionCount: Int
    let durationMinutes: Int
    let badgeText: String
}

struct StudyLawCard: Identifiable, Hashable {
    let id: String
    let track: ExamTrack
    let section: ExamSection
    let title: String
    let formulaOrRule: String
    let example: String
}

struct MockExamResult: Identifiable, Codable, Hashable {
    let id: String
    let date: Date
    let track: ExamTrack
    let examTitle: String
    let totalQuestions: Int
    let correctAnswers: Int
    let durationSecondsUsed: Int
    let sectionScores: [String: SectionScoreSummary]

    var percentage: Int {
        guard totalQuestions > 0 else { return 0 }
        return Int((Double(correctAnswers) / Double(totalQuestions) * 100.0).rounded())
    }
}

struct SectionScoreSummary: Codable, Hashable {
    let correct: Int
    let total: Int

    var percentage: Int {
        guard total > 0 else { return 0 }
        return Int((Double(correct) / Double(total) * 100.0).rounded())
    }
}

struct SectionProgressStat: Codable, Hashable {
    var answered: Int = 0
    var correct: Int = 0

    var accuracy: Int {
        guard answered > 0 else { return 0 }
        return Int((Double(correct) / Double(answered) * 100.0).rounded())
    }
}

struct PracticeSessionConfig: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let track: ExamTrack?
    let mode: TrainingMode
    let questions: [TrainingQuestion]
    let secondsPerQuestion: Int
}

struct MockExamSessionConfig: Identifiable, Hashable {
    let id = UUID()
    let blueprint: MockExamBlueprint
    let questions: [TrainingQuestion]
}
