import SwiftUI
import UIKit

enum StudyAppearanceMode: String, CaseIterable, Identifiable {
    case calmLight = "light"
    case nightSlate = "dark"

    var id: String { rawValue }

    var title: String {
        switch self {
        case .calmLight: return "نهاري هادئ"
        case .nightSlate: return "ليلي مريح"
        }
    }

    var iconName: String {
        switch self {
        case .calmLight: return "sun.max.fill"
        case .nightSlate: return "moon.stars.fill"
        }
    }

    var colorScheme: ColorScheme {
        switch self {
        case .calmLight: return .light
        case .nightSlate: return .dark
        }
    }
}

enum QiyasTheme {
    // Soft, eye-friendly academic surfaces (Warm Alabaster Paper in Light, Calm Slate in Dark)
    static let bgPrimary = Color(lightHex: "F4F6F4", darkHex: "111822")
    static let bgCard = Color(lightHex: "FFFFFF", darkHex: "19222E")
    static let bgCardElevated = Color(lightHex: "EBF1EE", darkHex: "212D3C")
    static let borderSubtle = Color(lightHex: "DFE7E3", darkHex: "2A384A")

    // Soothing high-school academic accent palette
    static let quduratGreen = Color(lightHex: "1E826C", darkHex: "48BA9F")
    static let tahsiliBlue = Color(lightHex: "2F669E", darkHex: "659AD2")
    static let gold = Color(lightHex: "C4841D", darkHex: "E5B35D")
    static let purple = Color(lightHex: "6B5B9E", darkHex: "9B8CD6")
    static let danger = Color(lightHex: "C95656", darkHex: "E47B7B")
    static let success = Color(lightHex: "238A5E", darkHex: "50C38E")

    // Soft ink typography (never harsh pure black or glaring white)
    static let textPrimary = Color(lightHex: "1A242B", darkHex: "EDF2F7")
    static let textSecondary = Color(lightHex: "5F6F7A", darkHex: "9AA8B5")
    static let shadowColor = Color(lightHex: "1A242B", darkHex: "000000")

    static func color(for track: ExamTrack) -> Color {
        switch track {
        case .qudurat: return quduratGreen
        case .tahsili: return tahsiliBlue
        }
    }

    static func color(for section: ExamSection) -> Color {
        switch section {
        case .quant: return quduratGreen
        case .verbal: return gold
        case .math: return tahsiliBlue
        case .physics: return purple
        case .chemistry: return Color(lightHex: "B8567E", darkHex: "D97EA3")
        case .biology: return success
        }
    }

    static func arabicLetter(for index: Int) -> String {
        let letters = ["أ", "ب", "ج", "د", "هـ"]
        if index >= 0 && index < letters.count {
            return letters[index]
        }
        return "\(index + 1)"
    }
}

extension Color {
    init(lightHex: String, darkHex: String) {
        self.init(uiColor: UIColor { traitCollection in
            traitCollection.userInterfaceStyle == .dark
                ? UIColor(Color(hex: darkHex))
                : UIColor(Color(hex: lightHex))
        })
    }

    init(hex: String) {
        let cleaned = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: cleaned).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch cleaned.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 30, 130, 108)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

// MARK: - Serene Ambient Background
struct CalmAmbientBackground: View {
    var accent: Color = QiyasTheme.quduratGreen

    var body: some View {
        ZStack {
            QiyasTheme.bgPrimary.ignoresSafeArea()

            RadialGradient(
                colors: [accent.opacity(0.09), .clear],
                center: .topTrailing,
                startRadius: 20,
                endRadius: 380
            )
            .ignoresSafeArea()

            RadialGradient(
                colors: [QiyasTheme.tahsiliBlue.opacity(0.07), .clear],
                center: .bottomLeading,
                startRadius: 20,
                endRadius: 400
            )
            .ignoresSafeArea()
        }
    }
}

// MARK: - Calm Card Styling
struct CalmCardModifier: ViewModifier {
    var accent: Color? = nil
    var cornerRadius: CGFloat = 22
    @Environment(\.colorScheme) private var colorScheme

    func body(content: Content) -> some View {
        let strokeColor = accent?.opacity(colorScheme == .dark ? 0.34 : 0.24)
            ?? QiyasTheme.borderSubtle
        let strokeWidth: CGFloat = accent == nil ? 1 : 1.2

        content
            .background(QiyasTheme.bgCard, in: RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(strokeColor, lineWidth: strokeWidth)
            )
            .shadow(
                color: QiyasTheme.shadowColor.opacity(colorScheme == .dark ? 0.22 : 0.055),
                radius: colorScheme == .dark ? 8 : 14,
                x: 0,
                y: colorScheme == .dark ? 4 : 6
            )
    }
}

extension View {
    func calmCard(accent: Color? = nil, cornerRadius: CGFloat = 22) -> some View {
        modifier(CalmCardModifier(accent: accent, cornerRadius: cornerRadius))
    }

    func studyAppearance() -> some View {
        modifier(StudyAppearanceModifier())
    }
}

struct StudyAppearanceModifier: ViewModifier {
    @AppStorage("qiyas_appearance_mode") private var appearanceRaw: String = StudyAppearanceMode.calmLight.rawValue

    func body(content: Content) -> some View {
        let mode = StudyAppearanceMode(rawValue: appearanceRaw) ?? .calmLight
        content.preferredColorScheme(mode.colorScheme)
    }
}

// MARK: - Brand Logo & Reusable Academic Components
struct BrandBadgeLogo: View {
    var size: CGFloat = 44

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: size * 0.3, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [QiyasTheme.quduratGreen, QiyasTheme.tahsiliBlue],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: size, height: size)
            RoundedRectangle(cornerRadius: size * 0.25, style: .continuous)
                .stroke(.white.opacity(0.28), lineWidth: 1)
                .frame(width: size - 4, height: size - 4)
            Image(systemName: "graduationcap.fill")
                .font(.system(size: size * 0.44, weight: .semibold))
                .foregroundStyle(.white)
        }
    }
}

struct MetricPillView: View {
    let title: String
    let value: String
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 3) {
            Text(title)
                .font(.system(size: 11, weight: .medium, design: .rounded))
                .foregroundStyle(QiyasTheme.textSecondary)
            Text(value)
                .font(.subheadline.weight(.bold))
                .foregroundStyle(color)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
        }
        .padding(.horizontal, 11)
        .padding(.vertical, 9)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(QiyasTheme.bgCardElevated, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
    }
}

struct CalmCircularRingView: View {
    let progress: Double
    let color: Color
    var size: CGFloat = 54
    var lineWidth: CGFloat = 6
    var centerText: String? = nil

    var body: some View {
        let clamped = min(1.0, max(0.0, progress))
        ZStack {
            Circle()
                .stroke(color.opacity(0.16), lineWidth: lineWidth)
            Circle()
                .trim(from: 0, to: clamped)
                .stroke(color, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                .rotationEffect(.degrees(-90))
                .animation(.easeOut(duration: 0.6), value: clamped)

            if let label = centerText {
                Text(label)
                    .font(.system(size: size * 0.24, weight: .bold, design: .rounded))
                    .foregroundStyle(QiyasTheme.textPrimary)
            }
        }
        .frame(width: size, height: size)
    }
}

struct StudyThemeToggleButton: View {
    @AppStorage("qiyas_appearance_mode") private var appearanceRaw: String = StudyAppearanceMode.calmLight.rawValue

    private var currentMode: StudyAppearanceMode {
        StudyAppearanceMode(rawValue: appearanceRaw) ?? .calmLight
    }

    var body: some View {
        Button {
            withAnimation(.easeInOut(duration: 0.25)) {
                appearanceRaw = (currentMode == .calmLight)
                    ? StudyAppearanceMode.nightSlate.rawValue
                    : StudyAppearanceMode.calmLight.rawValue
            }
        } label: {
            HStack(spacing: 5) {
                Image(systemName: currentMode == .calmLight ? "moon.stars.fill" : "sun.max.fill")
                    .font(.caption.bold())
                Text(currentMode == .calmLight ? "ليلي" : "نهاري")
                    .font(.caption2.bold())
            }
            .foregroundStyle(currentMode == .calmLight ? QiyasTheme.tahsiliBlue : QiyasTheme.gold)
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(QiyasTheme.bgCardElevated, in: Capsule())
        }
        .accessibilityLabel("تبديل المظهر النهاري والليلي")
    }
}
