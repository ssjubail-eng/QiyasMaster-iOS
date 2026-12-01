import SwiftUI
import PDFKit
import UniformTypeIdentifiers
import Compression

// MARK: - Native Geometric & Coordinate Graph Renderer
struct QuestionFigureView: View {
    let figure: QuestionFigure

    private func labelAt(_ idx: Int, fallback: String = "") -> String {
        guard idx >= 0 && idx < figure.labels.count else { return fallback }
        return figure.labels[idx]
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label("الشكل الهندسي / الرسم التوضيحي", systemImage: "triangle.circle.fill")
                .font(.caption.bold())
                .foregroundStyle(QiyasTheme.quduratGreen)

            ZStack {
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(QiyasTheme.bgCardElevated)

                switch figure.type {
                case .rightTriangle:
                    rightTriangleDiagram
                case .circleRadius:
                    circleDiagram
                case .shadedRectangleTriangle:
                    shadedRectangleDiagram
                case .supplementaryAngles:
                    supplementaryAnglesDiagram
                case .parallelLinesAngle:
                    parallelLinesDiagram
                case .regularHexagon:
                    regularHexagonDiagram
                case .coordinateParabola:
                    parabolaDiagram
                case .coordinateLineSlope:
                    lineSlopeDiagram
                }
            }
            .frame(height: 185)
            .environment(\.layoutDirection, .leftToRight)
        }
        .padding(12)
        .calmCard(accent: QiyasTheme.quduratGreen, cornerRadius: 18)
    }

    private var rightTriangleDiagram: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            let pA = CGPoint(x: w * 0.25, y: h * 0.18)
            let pB = CGPoint(x: w * 0.25, y: h * 0.78)
            let pC = CGPoint(x: w * 0.75, y: h * 0.78)

            ZStack {
                Path { path in
                    path.move(to: pA)
                    path.addLine(to: pB)
                    path.addLine(to: pC)
                    path.closeSubpath()
                }
                .fill(QiyasTheme.tahsiliBlue.opacity(0.14))

                Path { path in
                    path.move(to: pA)
                    path.addLine(to: pB)
                    path.addLine(to: pC)
                    path.closeSubpath()
                }
                .stroke(QiyasTheme.quduratGreen, lineWidth: 2.5)

                // Right-angle square marker
                Path { path in
                    path.move(to: CGPoint(x: pB.x, y: pB.y - 16))
                    path.addLine(to: CGPoint(x: pB.x + 16, y: pB.y - 16))
                    path.addLine(to: CGPoint(x: pB.x + 16, y: pB.y))
                }
                .stroke(QiyasTheme.gold, lineWidth: 2)

                Text(labelAt(0, fallback: "أ"))
                    .font(.caption.bold())
                    .foregroundStyle(QiyasTheme.textPrimary)
                    .position(x: pA.x - 30, y: (pA.y + pB.y) / 2)

                Text(labelAt(1, fallback: "ب"))
                    .font(.caption.bold())
                    .foregroundStyle(QiyasTheme.textPrimary)
                    .position(x: (pB.x + pC.x) / 2, y: pB.y + 16)

                Text(labelAt(2, fallback: "ج"))
                    .font(.caption.bold())
                    .foregroundStyle(QiyasTheme.gold)
                    .position(x: (pA.x + pC.x) / 2 + 26, y: (pA.y + pC.y) / 2 - 12)
            }
        }
    }

    private var circleDiagram: some View {
        GeometryReader { geo in
            let cx = geo.size.width / 2
            let cy = geo.size.height / 2
            let r: CGFloat = min(geo.size.width, geo.size.height) * 0.34

            ZStack {
                Circle()
                    .fill(QiyasTheme.tahsiliBlue.opacity(0.15))
                    .frame(width: r * 2, height: r * 2)
                Circle()
                    .stroke(QiyasTheme.tahsiliBlue, lineWidth: 2.5)
                    .frame(width: r * 2, height: r * 2)

                Path { path in
                    path.move(to: CGPoint(x: cx, y: cy))
                    path.addLine(to: CGPoint(x: cx + r, y: cy))
                }
                .stroke(QiyasTheme.gold, lineWidth: 2.5)

                Circle()
                    .fill(QiyasTheme.gold)
                    .frame(width: 7, height: 7)
                    .position(x: cx, y: cy)

                Text(labelAt(0, fallback: "نق"))
                    .font(.caption.bold())
                    .foregroundStyle(QiyasTheme.gold)
                    .position(x: cx + r * 0.5, y: cy - 14)

                if !labelAt(1).isEmpty {
                    Text(labelAt(1))
                        .font(.caption2.bold())
                        .foregroundStyle(QiyasTheme.textPrimary)
                        .position(x: cx, y: cy + r + 15)
                }
            }
        }
    }

    private var shadedRectangleDiagram: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            let left = w * 0.2
            let right = w * 0.8
            let top = h * 0.22
            let bottom = h * 0.78

            ZStack {
                Rectangle()
                    .stroke(QiyasTheme.tahsiliBlue, lineWidth: 2.5)
                    .frame(width: right - left, height: bottom - top)
                    .position(x: w / 2, y: h / 2)

                Path { path in
                    path.move(to: CGPoint(x: left, y: bottom))
                    path.addLine(to: CGPoint(x: w * 0.52, y: top))
                    path.addLine(to: CGPoint(x: right, y: bottom))
                    path.closeSubpath()
                }
                .fill(QiyasTheme.quduratGreen.opacity(0.38))

                Path { path in
                    path.move(to: CGPoint(x: left, y: bottom))
                    path.addLine(to: CGPoint(x: w * 0.52, y: top))
                    path.addLine(to: CGPoint(x: right, y: bottom))
                    path.closeSubpath()
                }
                .stroke(QiyasTheme.quduratGreen, lineWidth: 2)

                Text(labelAt(0, fallback: "العرض"))
                    .font(.caption.bold())
                    .foregroundStyle(QiyasTheme.textPrimary)
                    .position(x: left - 26, y: h / 2)

                Text(labelAt(1, fallback: "الطول"))
                    .font(.caption.bold())
                    .foregroundStyle(QiyasTheme.textPrimary)
                    .position(x: w / 2, y: bottom + 15)
            }
        }
    }

    private var supplementaryAnglesDiagram: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            let vertex = CGPoint(x: w * 0.5, y: h * 0.72)
            let rayEnd = CGPoint(x: w * 0.7, y: h * 0.24)

            ZStack {
                Path { path in
                    path.move(to: CGPoint(x: w * 0.14, y: vertex.y))
                    path.addLine(to: CGPoint(x: w * 0.86, y: vertex.y))
                    path.move(to: vertex)
                    path.addLine(to: rayEnd)
                }
                .stroke(QiyasTheme.quduratGreen, lineWidth: 2.5)

                Text(labelAt(0, fallback: "٢س"))
                    .font(.subheadline.bold())
                    .foregroundStyle(QiyasTheme.gold)
                    .position(x: vertex.x + 48, y: vertex.y - 22)

                Text(labelAt(1, fallback: "س"))
                    .font(.subheadline.bold())
                    .foregroundStyle(QiyasTheme.tahsiliBlue)
                    .position(x: vertex.x - 42, y: vertex.y - 22)
            }
        }
    }

    private var parallelLinesDiagram: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height

            ZStack {
                Path { path in
                    path.move(to: CGPoint(x: w * 0.15, y: h * 0.34))
                    path.addLine(to: CGPoint(x: w * 0.85, y: h * 0.34))
                    path.move(to: CGPoint(x: w * 0.15, y: h * 0.7))
                    path.addLine(to: CGPoint(x: w * 0.85, y: h * 0.7))
                    path.move(to: CGPoint(x: w * 0.32, y: h * 0.14))
                    path.addLine(to: CGPoint(x: w * 0.68, y: h * 0.88))
                }
                .stroke(QiyasTheme.tahsiliBlue, lineWidth: 2.5)

                Text(labelAt(0, fallback: "١١٠°"))
                    .font(.caption.bold())
                    .foregroundStyle(QiyasTheme.gold)
                    .position(x: w * 0.52, y: h * 0.34 - 16)

                Text(labelAt(1, fallback: "س"))
                    .font(.caption.bold())
                    .foregroundStyle(QiyasTheme.quduratGreen)
                    .position(x: w * 0.67, y: h * 0.7 - 16)
            }
        }
    }

    private var regularHexagonDiagram: some View {
        GeometryReader { geo in
            let cx = geo.size.width / 2
            let cy = geo.size.height / 2
            let r: CGFloat = min(geo.size.width, geo.size.height) * 0.34

            ZStack {
                Path { path in
                    for i in 0..<6 {
                        let angle = Double(i) * (.pi / 3.0) - (.pi / 6.0)
                        let pt = CGPoint(x: cx + r * CGFloat(cos(angle)), y: cy + r * CGFloat(sin(angle)))
                        if i == 0 { path.move(to: pt) } else { path.addLine(to: pt) }
                    }
                    path.closeSubpath()
                }
                .fill(QiyasTheme.purple.opacity(0.16))

                Path { path in
                    for i in 0..<6 {
                        let angle = Double(i) * (.pi / 3.0) - (.pi / 6.0)
                        let pt = CGPoint(x: cx + r * CGFloat(cos(angle)), y: cy + r * CGFloat(sin(angle)))
                        if i == 0 { path.move(to: pt) } else { path.addLine(to: pt) }
                    }
                    path.closeSubpath()
                }
                .stroke(QiyasTheme.purple, lineWidth: 2.5)

                Text(labelAt(0, fallback: "ضلع = ٤"))
                    .font(.caption.bold())
                    .foregroundStyle(QiyasTheme.textPrimary)
                    .position(x: cx, y: cy)
            }
        }
    }

    private var parabolaDiagram: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            let cx = w * 0.5
            let cy = h * 0.62

            ZStack {
                Path { path in
                    path.move(to: CGPoint(x: w * 0.14, y: cy))
                    path.addLine(to: CGPoint(x: w * 0.86, y: cy))
                    path.move(to: CGPoint(x: cx, y: h * 0.12))
                    path.addLine(to: CGPoint(x: cx, y: h * 0.88))
                }
                .stroke(QiyasTheme.textSecondary.opacity(0.55), lineWidth: 1.5)

                Path { path in
                    let steps = 40
                    for i in 0...steps {
                        let t = -1.0 + 2.0 * Double(i) / Double(steps)
                        let px = cx + CGFloat(t * 70.0)
                        let py = (cy + 16) - CGFloat(t * t * 85.0)
                        if i == 0 { path.move(to: CGPoint(x: px, y: py)) }
                        else { path.addLine(to: CGPoint(x: px, y: py)) }
                    }
                }
                .stroke(QiyasTheme.quduratGreen, lineWidth: 2.5)

                Text(labelAt(0, fallback: "الرأس (٠، -٤)"))
                    .font(.caption2.bold())
                    .foregroundStyle(QiyasTheme.gold)
                    .position(x: cx + 52, y: cy + 28)
            }
        }
    }

    private var lineSlopeDiagram: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            let ox = w * 0.35
            let oy = h * 0.72
            let p1 = CGPoint(x: ox, y: oy - 36)
            let p2 = CGPoint(x: ox + 75, y: oy - 84)

            ZStack {
                Path { path in
                    path.move(to: CGPoint(x: w * 0.14, y: oy))
                    path.addLine(to: CGPoint(x: w * 0.86, y: oy))
                    path.move(to: CGPoint(x: ox, y: h * 0.12))
                    path.addLine(to: CGPoint(x: ox, y: h * 0.88))
                }
                .stroke(QiyasTheme.textSecondary.opacity(0.55), lineWidth: 1.5)

                Path { path in
                    path.move(to: CGPoint(x: ox - 45, y: oy - 7))
                    path.addLine(to: CGPoint(x: ox + 115, y: oy - 110))
                }
                .stroke(QiyasTheme.tahsiliBlue, lineWidth: 2.5)

                Circle().fill(QiyasTheme.gold).frame(width: 8, height: 8).position(p1)
                Circle().fill(QiyasTheme.gold).frame(width: 8, height: 8).position(p2)

                Text(labelAt(0, fallback: "(٠، ٢)"))
                    .font(.caption2.bold())
                    .foregroundStyle(QiyasTheme.gold)
                    .position(x: p1.x - 28, y: p1.y - 10)

                Text(labelAt(1, fallback: "(٣، ٨)"))
                    .font(.caption2.bold())
                    .foregroundStyle(QiyasTheme.gold)
                    .position(x: p2.x + 28, y: p2.y - 10)
            }
        }
    }
}

// MARK: - Interactive Math & Quant Scratchpad Sheet
struct ScratchStroke: Identifiable {
    let id = UUID()
    var points: [CGPoint]
    let color: Color
    let lineWidth: CGFloat
}

struct MathScratchpadSheet: View {
    let questionPrompt: String
    @Environment(\.dismiss) private var dismiss

    @State private var strokes: [ScratchStroke] = []
    @State private var activeStroke: ScratchStroke?
    @State private var selectedColorIndex: Int = 0
    @State private var lineWidth: CGFloat = 3.0
    @State private var showGrid: Bool = true

    private let palette: [Color] = [
        QiyasTheme.textPrimary,
        QiyasTheme.quduratGreen,
        QiyasTheme.tahsiliBlue,
        QiyasTheme.gold,
        QiyasTheme.danger
    ]

    private var selectedColor: Color {
        guard selectedColorIndex >= 0 && selectedColorIndex < palette.count else {
            return QiyasTheme.textPrimary
        }
        return palette[selectedColorIndex]
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Question Reference Banner
                Text(questionPrompt)
                    .font(.caption)
                    .foregroundStyle(QiyasTheme.textSecondary)
                    .lineLimit(3)
                    .padding(12)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(QiyasTheme.bgCard)
                    .overlay(alignment: .bottom) {
                        Rectangle().fill(QiyasTheme.borderSubtle).frame(height: 1)
                    }

                // Drawing Canvas (Calm Notebook Paper)
                ZStack {
                    QiyasTheme.bgPrimary

                    if showGrid {
                        Canvas { context, size in
                            let step: CGFloat = 28
                            var x: CGFloat = 0
                            while x <= size.width {
                                var path = Path()
                                path.move(to: CGPoint(x: x, y: 0))
                                path.addLine(to: CGPoint(x: x, y: size.height))
                                context.stroke(path, with: .color(QiyasTheme.textSecondary.opacity(0.12)), lineWidth: 1)
                                x += step
                            }
                            var y: CGFloat = 0
                            while y <= size.height {
                                var path = Path()
                                path.move(to: CGPoint(x: 0, y: y))
                                path.addLine(to: CGPoint(x: size.width, y: y))
                                context.stroke(path, with: .color(QiyasTheme.textSecondary.opacity(0.12)), lineWidth: 1)
                                y += step
                            }
                        }
                    }

                    Canvas { context, _ in
                        for stroke in strokes {
                            drawStroke(stroke, in: &context)
                        }
                        if let active = activeStroke {
                            drawStroke(active, in: &context)
                        }
                    }

                    if strokes.isEmpty && activeStroke == nil {
                        VStack(spacing: 6) {
                            Image(systemName: "pencil.and.outline")
                                .font(.largeTitle)
                                .foregroundStyle(QiyasTheme.textSecondary.opacity(0.45))
                            Text("اكتب معادلاتك أو ارسم الشكل الهندسي هنا بإصبعك أو القلم")
                                .font(.caption)
                                .foregroundStyle(QiyasTheme.textSecondary.opacity(0.75))
                        }
                        .allowsHitTesting(false)
                    }
                }
                .contentShape(Rectangle())
                .gesture(
                    DragGesture(minimumDistance: 0)
                        .onChanged { value in
                            if activeStroke == nil {
                                activeStroke = ScratchStroke(points: [value.location], color: selectedColor, lineWidth: lineWidth)
                            } else {
                                activeStroke?.points.append(value.location)
                            }
                        }
                        .onEnded { _ in
                            if let finished = activeStroke {
                                strokes.append(finished)
                                activeStroke = nil
                            }
                        }
                )

                // Toolbar
                HStack(spacing: 12) {
                    ForEach(Array(palette.enumerated()), id: \.offset) { idx, color in
                        Button {
                            selectedColorIndex = idx
                        } label: {
                            Circle()
                                .fill(color)
                                .frame(width: 26, height: 26)
                                .overlay(
                                    Circle()
                                        .stroke(QiyasTheme.quduratGreen, lineWidth: selectedColorIndex == idx ? 2.5 : 0)
                                        .padding(-3)
                                )
                        }
                    }

                    Spacer()

                    Button {
                        showGrid.toggle()
                    } label: {
                        Image(systemName: showGrid ? "grid" : "square")
                            .foregroundStyle(showGrid ? QiyasTheme.quduratGreen : QiyasTheme.textSecondary)
                            .padding(8)
                            .background(QiyasTheme.bgCardElevated, in: Circle())
                    }

                    Button {
                        if !strokes.isEmpty { strokes.removeLast() }
                    } label: {
                        Image(systemName: "arrow.uturn.backward")
                            .foregroundStyle(QiyasTheme.textPrimary)
                            .padding(8)
                            .background(QiyasTheme.bgCardElevated, in: Circle())
                    }
                    .disabled(strokes.isEmpty)

                    Button {
                        strokes.removeAll()
                    } label: {
                        Image(systemName: "trash")
                            .foregroundStyle(QiyasTheme.danger)
                            .padding(8)
                            .background(QiyasTheme.bgCardElevated, in: Circle())
                    }
                    .disabled(strokes.isEmpty)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(QiyasTheme.bgCard)
                .overlay(alignment: .top) {
                    Rectangle().fill(QiyasTheme.borderSubtle).frame(height: 1)
                }
            }
            .navigationTitle("مسودة الحل والرسومات")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("إغلاق") { dismiss() }
                        .fontWeight(.bold)
                }
            }
        }
        .studyAppearance()
        .environment(\.layoutDirection, .rightToLeft)
    }

    private func drawStroke(_ stroke: ScratchStroke, in context: inout GraphicsContext) {
        guard let first = stroke.points.first else { return }
        var path = Path()
        path.move(to: first)
        for pt in stroke.points.dropFirst() {
            path.addLine(to: pt)
        }
        context.stroke(
            path,
            with: .color(stroke.color),
            style: StrokeStyle(lineWidth: stroke.lineWidth, lineCap: .round, lineJoin: .round)
        )
    }
}

// MARK: - Professional Scientific Calculator (Math & Physics)

enum ScientificMathEvaluator {
    private enum Token {
        case number(Double)
        case ident(String)
        case op(Character)
    }

    static func evaluate(_ rawExpr: String, isDegrees: Bool, ans: Double) throws -> Double {
        let normalized = rawExpr
            .replacingOccurrences(of: "×", with: "*")
            .replacingOccurrences(of: "÷", with: "/")
            .replacingOccurrences(of: "−", with: "-")
            .replacingOccurrences(of: "π", with: "pi")
            .replacingOccurrences(of: "√", with: "sqrt")
            .replacingOccurrences(of: " ", with: "")

        guard !normalized.isEmpty else { return 0 }

        let chars = Array(normalized)
        var rawTokens: [Token] = []
        var i = 0

        while i < chars.count {
            let ch = chars[i]
            if ch.isNumber || ch == "." {
                var numStr = ""
                while i < chars.count && (chars[i].isNumber || chars[i] == ".") {
                    numStr.append(chars[i])
                    i += 1
                }
                if i < chars.count && (chars[i] == "e" || chars[i] == "E") {
                    if i + 1 < chars.count && (chars[i + 1].isNumber || chars[i + 1] == "+" || chars[i + 1] == "-") {
                        numStr.append(chars[i])
                        i += 1
                        if chars[i] == "+" || chars[i] == "-" {
                            numStr.append(chars[i])
                            i += 1
                        }
                        while i < chars.count && chars[i].isNumber {
                            numStr.append(chars[i])
                            i += 1
                        }
                    }
                }
                guard let v = Double(numStr) else {
                    throw NSError(domain: "Calc", code: 1, userInfo: [NSLocalizedDescriptionKey: "رقم غير صالح"])
                }
                rawTokens.append(.number(v))
                continue
            }

            if ch.isLetter {
                var ident = ""
                while i < chars.count && (chars[i].isLetter || chars[i].isNumber) {
                    ident.append(chars[i])
                    i += 1
                }
                rawTokens.append(.ident(ident.lowercased()))
                continue
            }

            if "+-*/^()%!".contains(ch) {
                rawTokens.append(.op(ch))
                i += 1
                continue
            }

            throw NSError(domain: "Calc", code: 2, userInfo: [NSLocalizedDescriptionKey: "رمز غير معروف"])
        }

        // Implicit multiplication
        var tokens: [Token] = []
        for cur in rawTokens {
            if let prev = tokens.last {
                let prevEndsVal: Bool = {
                    switch prev {
                    case .number: return true
                    case .op(let c): return c == ")" || c == "!" || c == "%"
                    case .ident(let s): return s == "pi" || s == "e" || s == "ans"
                    }
                }()
                let curStartsVal: Bool = {
                    switch cur {
                    case .number, .ident: return true
                    case .op(let c): return c == "("
                    }
                }()
                if prevEndsVal && curStartsVal {
                    tokens.append(.op("*"))
                }
            }
            tokens.append(cur)
        }

        var pos = 0

        func peek() -> Token? { pos < tokens.count ? tokens[pos] : nil }
        func consume() -> Token { let t = tokens[pos]; pos += 1; return t }

        func toRad(_ x: Double) -> Double { isDegrees ? x * .pi / 180.0 : x }
        func fromRad(_ x: Double) -> Double { isDegrees ? x * 180.0 / .pi : x }

        func factorial(_ n: Double) throws -> Double {
            guard n.isFinite, n >= 0, n <= 170, floor(n) == n else {
                throw NSError(domain: "Calc", code: 3, userInfo: [NSLocalizedDescriptionKey: "قيمة غير صالحة للمضروب"])
            }
            var res = 1.0
            if n >= 2 {
                for k in 2...Int(n) { res *= Double(k) }
            }
            return res
        }

        func parseAddSub() throws -> Double {
            var left = try parseMulDiv()
            while case .op(let c) = peek(), c == "+" || c == "-" {
                _ = consume()
                let right = try parseMulDiv()
                left = c == "+" ? left + right : left - right
            }
            return left
        }

        func parseMulDiv() throws -> Double {
            var left = try parsePower()
            while case .op(let c) = peek(), c == "*" || c == "/" {
                _ = consume()
                let right = try parsePower()
                if c == "/" {
                    if right == 0 {
                        throw NSError(domain: "Calc", code: 4, userInfo: [NSLocalizedDescriptionKey: "لا يمكن القسمة على صفر"])
                    }
                    left /= right
                } else {
                    left *= right
                }
            }
            return left
        }

        func parsePower() throws -> Double {
            let base = try parseUnary()
            if case .op("^") = peek() {
                _ = consume()
                let exp = try parsePower()
                return pow(base, exp)
            }
            return base
        }

        func parseUnary() throws -> Double {
            if case .op(let c) = peek(), c == "+" || c == "-" {
                _ = consume()
                let val = try parseUnary()
                return c == "-" ? -val : val
            }
            return try parsePostfix()
        }

        func parsePostfix() throws -> Double {
            var val = try parsePrimary()
            while case .op(let c) = peek(), c == "!" || c == "%" {
                _ = consume()
                val = c == "!" ? try factorial(val) : (val / 100.0)
            }
            return val
        }

        func parsePrimary() throws -> Double {
            guard let t = peek() else {
                throw NSError(domain: "Calc", code: 5, userInfo: [NSLocalizedDescriptionKey: "تعبير غير مكتمل"])
            }
            switch t {
            case .number(let v):
                _ = consume()
                return v
            case .op("("):
                _ = consume()
                let v = try parseAddSub()
                guard case .op(")") = peek() else {
                    throw NSError(domain: "Calc", code: 6, userInfo: [NSLocalizedDescriptionKey: "قوس غير مغلق"])
                }
                _ = consume()
                return v
            case .ident(let fn):
                _ = consume()
                if fn == "pi" { return .pi }
                if fn == "e" { return M_E }
                if fn == "ans" { return ans }
                guard case .op("(") = peek() else {
                    throw NSError(domain: "Calc", code: 7, userInfo: [NSLocalizedDescriptionKey: "ضع أقواساً بعد \(fn)"])
                }
                _ = consume()
                let arg = try parseAddSub()
                guard case .op(")") = peek() else {
                    throw NSError(domain: "Calc", code: 8, userInfo: [NSLocalizedDescriptionKey: "قوس غير مغلق"])
                }
                _ = consume()
                switch fn {
                case "sin": return sin(toRad(arg))
                case "cos": return cos(toRad(arg))
                case "tan": return tan(toRad(arg))
                case "asin": return fromRad(asin(arg))
                case "acos": return fromRad(acos(arg))
                case "atan": return fromRad(atan(arg))
                case "sqrt": return sqrt(arg)
                case "cbrt": return cbrt(arg)
                case "log": return log10(arg)
                case "ln": return log(arg)
                case "exp": return exp(arg)
                case "abs": return abs(arg)
                default:
                    throw NSError(domain: "Calc", code: 9, userInfo: [NSLocalizedDescriptionKey: "دالة غير معروفة"])
                }
            default:
                throw NSError(domain: "Calc", code: 10, userInfo: [NSLocalizedDescriptionKey: "صيغة غير صحيحة"])
            }
        }

        let res = try parseAddSub()
        guard pos == tokens.count else {
            throw NSError(domain: "Calc", code: 11, userInfo: [NSLocalizedDescriptionKey: "رموز إضافية غير مفهومة"])
        }
        guard res.isFinite else {
            throw NSError(domain: "Calc", code: 12, userInfo: [NSLocalizedDescriptionKey: "نتيجة خارج النطاق"])
        }
        return abs(res) < 1e-12 ? 0 : res
    }

    static func formatNumber(_ value: Double) -> String {
        if value == 0 { return "0" }
        if abs(value) >= 1e10 || (abs(value) > 0 && abs(value) < 1e-5) {
            return String(format: "%.6g", value)
        }
        let rounded = (value * 1_000_000_000).rounded() / 1_000_000_000
        if rounded == floor(rounded) && abs(rounded) < 1e12 {
            return String(format: "%.0f", rounded)
        }
        var str = String(format: "%.8f", rounded)
        while str.contains(".") && (str.hasSuffix("0") || str.hasSuffix(".")) {
            str.removeLast()
        }
        return str
    }
}

struct ScientificCalculatorSheet: View {
    let subjectTitle: String
    @Environment(\.dismiss) private var dismiss

    @State private var expr: String = ""
    @State private var resultText: String = "0"
    @State private var ansValue: Double = 0
    @State private var isDegrees: Bool = true
    @State private var showConstants: Bool = false
    @State private var history: [(expr: String, res: String)] = []

    private let constants: [(label: String, value: String, title: String)] = [
        ("g = 9.8", "9.8", "تسارع الجاذبية"),
        ("c = 3×10⁸", "3e8", "سرعة الضوء"),
        ("h = 6.626e-34", "6.626e-34", "ثابت بلانك"),
        ("e = 1.602e-19", "1.602e-19", "شحنة الإلكترون"),
        ("k = 8.99e9", "8.99e9", "ثابت كولوم"),
        ("G = 6.674e-11", "6.674e-11", "ثابت الجذب"),
        ("Nₐ = 6.022e23", "6.022e23", "أفوجادرو"),
        ("R = 8.314", "8.314", "ثابت الغازات")
    ]

    private let keyRows: [[(label: String, insert: String?, action: String?, style: Int)]] = [
        [("sin", "sin(", nil, 1), ("cos", "cos(", nil, 1), ("tan", "tan(", nil, 1), ("log", "log(", nil, 1), ("ln", "ln(", nil, 1)],
        [("sin⁻¹", "asin(", nil, 1), ("cos⁻¹", "acos(", nil, 1), ("tan⁻¹", "atan(", nil, 1), ("√", "√(", nil, 1), ("xʸ", "^", nil, 1)],
        [("x²", "^2", nil, 1), ("x³", "^3", nil, 1), ("10ˣ", "10^(", nil, 1), ("eˣ", "exp(", nil, 1), ("n!", "!", nil, 1)],
        [("(", "(", nil, 1), (")", ")", nil, 1), ("π", "π", nil, 1), ("e", "e", nil, 1), ("×10ˣ", "*10^", nil, 1)],
        [("7", "7", nil, 0), ("8", "8", nil, 0), ("9", "9", nil, 0), ("⌫", nil, "bksp", 3), ("AC", nil, "ac", 4)],
        [("4", "4", nil, 0), ("5", "5", nil, 0), ("6", "6", nil, 0), ("×", "×", nil, 2), ("÷", "÷", nil, 2)],
        [("1", "1", nil, 0), ("2", "2", nil, 0), ("3", "3", nil, 0), ("+", "+", nil, 2), ("−", "−", nil, 2)],
        [("0", "0", nil, 0), (".", ".", nil, 0), ("ANS", "ANS", nil, 1), ("%", "%", nil, 1), ("=", nil, "eq", 5)]
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 12) {
                    VStack(alignment: .trailing, spacing: 6) {
                        Text(expr.isEmpty ? "0" : expr)
                            .font(.system(.subheadline, design: .monospaced))
                            .foregroundStyle(.white.opacity(0.75))
                            .frame(maxWidth: .infinity, alignment: .trailing)
                            .lineLimit(2)

                        Text(resultText)
                            .font(.system(size: 28, weight: .bold, design: .monospaced))
                            .foregroundStyle(Color(hex: "6CE0C3"))
                            .frame(maxWidth: .infinity, alignment: .trailing)
                            .minimumScaleFactor(0.5)
                            .lineLimit(1)
                    }
                    .environment(\.layoutDirection, .leftToRight)
                    .padding(14)
                    .background(
                        LinearGradient(colors: [Color(hex: "13222F"), Color(hex: "16332D")], startPoint: .topLeading, endPoint: .bottomTrailing),
                        in: RoundedRectangle(cornerRadius: 18, style: .continuous)
                    )

                    if !history.isEmpty {
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 8) {
                                ForEach(Array(history.prefix(4).enumerated()), id: \.offset) { _, item in
                                    Button {
                                        expr = item.expr
                                        resultText = item.res
                                    } label: {
                                        Text("\(item.expr) = \(item.res)")
                                            .font(.caption2.monospaced())
                                            .padding(.horizontal, 10)
                                            .padding(.vertical, 5)
                                            .background(QiyasTheme.bgCardElevated, in: Capsule())
                                    }
                                    .foregroundStyle(QiyasTheme.textPrimary)
                                }
                            }
                        }
                    }

                    HStack {
                        Button {
                            withAnimation { showConstants.toggle() }
                        } label: {
                            Label("ثوابت الفيزياء", systemImage: showConstants ? "chevron.up" : "chevron.down")
                                .font(.caption.bold())
                        }
                        .buttonStyle(.bordered)
                        .tint(QiyasTheme.gold)

                        Spacer()

                        Button {
                            isDegrees.toggle()
                        } label: {
                            Text(isDegrees ? "DEG" : "RAD")
                                .font(.caption.bold())
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(QiyasTheme.tahsiliBlue.opacity(0.15), in: Capsule())
                                .foregroundStyle(QiyasTheme.tahsiliBlue)
                        }
                    }

                    if showConstants {
                        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 8) {
                            ForEach(constants, id: \.value) { c in
                                Button {
                                    expr += c.value
                                } label: {
                                    VStack(spacing: 2) {
                                        Text(c.label)
                                            .font(.caption2.bold().monospaced())
                                            .foregroundStyle(QiyasTheme.textPrimary)
                                        Text(c.title)
                                            .font(.system(size: 10))
                                            .foregroundStyle(QiyasTheme.textSecondary)
                                    }
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 7)
                                    .background(QiyasTheme.bgCardElevated, in: RoundedRectangle(cornerRadius: 10))
                                }
                            }
                        }
                    }

                    VStack(spacing: 7) {
                        ForEach(Array(keyRows.enumerated()), id: \.offset) { _, row in
                            HStack(spacing: 7) {
                                ForEach(Array(row.enumerated()), id: \.offset) { _, key in
                                    Button {
                                        handleKey(insert: key.insert, action: key.action)
                                    } label: {
                                        Text(key.label)
                                            .font(key.style == 1 ? .caption.bold() : .subheadline.bold())
                                            .frame(maxWidth: .infinity)
                                            .frame(height: 44)
                                            .background(keyBg(key.style), in: RoundedRectangle(cornerRadius: 12, style: .continuous))
                                            .foregroundStyle(keyFg(key.style))
                                    }
                                }
                            }
                        }
                    }
                    .environment(\.layoutDirection, .leftToRight)
                }
                .padding(14)
            }
            .background(CalmAmbientBackground(accent: QiyasTheme.gold))
            .navigationTitle("الحاسبة العلمية (\(subjectTitle))")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("إغلاق") { dismiss() }
                        .fontWeight(.bold)
                }
            }
        }
        .studyAppearance()
        .environment(\.layoutDirection, .rightToLeft)
    }

    private func handleKey(insert: String?, action: String?) {
        if let ins = insert {
            expr += ins
            return
        }
        switch action {
        case "ac":
            expr = ""
            resultText = "0"
        case "bksp":
            if !expr.isEmpty { expr.removeLast() }
        case "eq":
            do {
                let val = try ScientificMathEvaluator.evaluate(expr, isDegrees: isDegrees, ans: ansValue)
                ansValue = val
                let formatted = ScientificMathEvaluator.formatNumber(val)
                resultText = formatted
                history.insert((expr: expr.isEmpty ? "0" : expr, res: formatted), at: 0)
                if history.count > 8 { history.removeLast() }
            } catch {
                resultText = error.localizedDescription
            }
        default:
            break
        }
    }

    private func keyBg(_ style: Int) -> Color {
        switch style {
        case 1: return QiyasTheme.bgCardElevated
        case 2: return QiyasTheme.quduratGreen.opacity(0.16)
        case 3: return QiyasTheme.gold.opacity(0.18)
        case 4: return QiyasTheme.danger.opacity(0.18)
        case 5: return QiyasTheme.quduratGreen
        default: return QiyasTheme.bgCard
        }
    }

    private func keyFg(_ style: Int) -> Color {
        switch style {
        case 1: return QiyasTheme.tahsiliBlue
        case 2: return QiyasTheme.quduratGreen
        case 3: return QiyasTheme.gold
        case 4: return QiyasTheme.danger
        case 5: return .white
        default: return QiyasTheme.textPrimary
        }
    }
}

// MARK: - Pure Swift Word (.docx) <-> PDF Converter (Pro Feature)

enum PureSwiftZipArchive {
    private static let crcTable: [UInt32] = {
        (0..<256).map { i -> UInt32 in
            var c = UInt32(i)
            for _ in 0..<8 {
                c = (c & 1) != 0 ? (0xEDB88320 ^ (c >> 1)) : (c >> 1)
            }
            return c
        }
    }()

    static func crc32(_ data: Data) -> UInt32 {
        var crc: UInt32 = 0xFFFFFFFF
        for b in data {
            let idx = Int((crc ^ UInt32(b)) & 0xFF)
            crc = crcTable[idx] ^ (crc >> 8)
        }
        return crc ^ 0xFFFFFFFF
    }

    private static func readUInt16(_ data: Data, _ offset: Int) -> UInt16 {
        UInt16(data[offset]) | (UInt16(data[offset + 1]) << 8)
    }

    private static func readUInt32(_ data: Data, _ offset: Int) -> UInt32 {
        UInt32(data[offset])
        | (UInt32(data[offset + 1]) << 8)
        | (UInt32(data[offset + 2]) << 16)
        | (UInt32(data[offset + 3]) << 24)
    }

    private static func appendUInt16(_ out: inout Data, _ v: UInt16) {
        out.append(UInt8(v & 0xFF))
        out.append(UInt8((v >> 8) & 0xFF))
    }

    private static func appendUInt32(_ out: inout Data, _ v: UInt32) {
        out.append(UInt8(v & 0xFF))
        out.append(UInt8((v >> 8) & 0xFF))
        out.append(UInt8((v >> 16) & 0xFF))
        out.append(UInt8((v >> 24) & 0xFF))
    }

    static func extractEntry(named targetPath: String, from zipData: Data) -> Data? {
        guard zipData.count >= 22 else { return nil }
        let searchStart = max(0, zipData.count - 65557)
        var eocdOffset: Int?
        var idx = zipData.count - 22
        while idx >= searchStart {
            if readUInt32(zipData, idx) == 0x06054B50 {
                eocdOffset = idx
                break
            }
            idx -= 1
        }
        guard let eocd = eocdOffset else { return nil }
        let totalEntries = Int(readUInt16(zipData, eocd + 10))
        var cdOffset = Int(readUInt32(zipData, eocd + 16))

        for _ in 0..<totalEntries {
            guard cdOffset + 46 <= zipData.count, readUInt32(zipData, cdOffset) == 0x02014B50 else { break }
            let method = readUInt16(zipData, cdOffset + 10)
            let compSize = Int(readUInt32(zipData, cdOffset + 20))
            let uncompSize = Int(readUInt32(zipData, cdOffset + 24))
            let nameLen = Int(readUInt16(zipData, cdOffset + 28))
            let extraLen = Int(readUInt16(zipData, cdOffset + 30))
            let commentLen = Int(readUInt16(zipData, cdOffset + 32))
            let localOffset = Int(readUInt32(zipData, cdOffset + 42))

            let nameStart = cdOffset + 46
            guard nameStart + nameLen <= zipData.count else { break }
            let entryName = String(data: zipData.subdata(in: nameStart..<(nameStart + nameLen)), encoding: .utf8) ?? ""

            if entryName == targetPath {
                guard localOffset + 30 <= zipData.count, readUInt32(zipData, localOffset) == 0x04034B50 else { return nil }
                let lNameLen = Int(readUInt16(zipData, localOffset + 26))
                let lExtraLen = Int(readUInt16(zipData, localOffset + 28))
                let dataStart = localOffset + 30 + lNameLen + lExtraLen
                guard dataStart + compSize <= zipData.count else { return nil }
                let payload = zipData.subdata(in: dataStart..<(dataStart + compSize))

                if method == 0 {
                    return payload
                } else if method == 8 {
                    let cap = max(uncompSize + 1024, compSize * 6)
                    var dest = Data(count: cap)
                    let decodedCount = payload.withUnsafeBytes { srcPtr -> Int in
                        guard let srcBase = srcPtr.bindMemory(to: UInt8.self).baseAddress else { return 0 }
                        return dest.withUnsafeMutableBytes { dstPtr -> Int in
                            guard let dstBase = dstPtr.bindMemory(to: UInt8.self).baseAddress else { return 0 }
                            return compression_decode_buffer(dstBase, cap, srcBase, compSize, nil, COMPRESSION_ZLIB)
                        }
                    }
                    guard decodedCount > 0 else { return nil }
                    dest.count = decodedCount
                    return dest
                }
                return nil
            }

            cdOffset = nameStart + nameLen + extraLen + commentLen
        }
        return nil
    }

    static func buildZip(entries: [(path: String, data: Data)]) -> Data {
        var out = Data()
        var centralDir = Data()

        for item in entries {
            let nameData = Data(item.path.utf8)
            let crc = crc32(item.data)
            let size = UInt32(item.data.count)
            let localOffset = UInt32(out.count)

            appendUInt32(&out, 0x04034B50)
            appendUInt16(&out, 20)
            appendUInt16(&out, 0x0800)
            appendUInt16(&out, 0) // STORED
            appendUInt16(&out, 0)
            appendUInt16(&out, 0)
            appendUInt32(&out, crc)
            appendUInt32(&out, size)
            appendUInt32(&out, size)
            appendUInt16(&out, UInt16(nameData.count))
            appendUInt16(&out, 0)
            out.append(nameData)
            out.append(item.data)

            appendUInt32(&centralDir, 0x02014B50)
            appendUInt16(&centralDir, 20)
            appendUInt16(&centralDir, 20)
            appendUInt16(&centralDir, 0x0800)
            appendUInt16(&centralDir, 0)
            appendUInt16(&centralDir, 0)
            appendUInt16(&centralDir, 0)
            appendUInt32(&centralDir, crc)
            appendUInt32(&centralDir, size)
            appendUInt32(&centralDir, size)
            appendUInt16(&centralDir, UInt16(nameData.count))
            appendUInt16(&centralDir, 0)
            appendUInt16(&centralDir, 0)
            appendUInt16(&centralDir, 0)
            appendUInt16(&centralDir, 0)
            appendUInt32(&centralDir, 0)
            appendUInt32(&centralDir, localOffset)
            centralDir.append(nameData)
        }

        let cdOffset = UInt32(out.count)
        let cdSize = UInt32(centralDir.count)
        out.append(centralDir)

        appendUInt32(&out, 0x06054B50)
        appendUInt16(&out, 0)
        appendUInt16(&out, 0)
        appendUInt16(&out, UInt16(entries.count))
        appendUInt16(&out, UInt16(entries.count))
        appendUInt32(&out, cdSize)
        appendUInt32(&out, cdOffset)
        appendUInt16(&out, 0)
        return out
    }
}

final class DocxWordXmlParser: NSObject, XMLParserDelegate {
    private(set) var paragraphs: [String] = []
    private var currentParagraph = ""
    private var insideText = false

    func parse(xmlData: Data) -> [String] {
        paragraphs = []
        currentParagraph = ""
        insideText = false
        let parser = XMLParser(data: xmlData)
        parser.delegate = self
        parser.parse()
        return paragraphs
    }

    func parser(_ parser: XMLParser, didStartElement elementName: String, namespaceURI: String?, qualifiedName qName: String?, attributes attributeDict: [String: String] = [:]) {
        if elementName == "w:p" || elementName.hasSuffix(":p") {
            currentParagraph = ""
        } else if elementName == "w:t" || elementName.hasSuffix(":t") {
            insideText = true
        } else if elementName == "w:br" || elementName.hasSuffix(":br") {
            currentParagraph.append("\n")
        } else if elementName == "w:tab" || elementName.hasSuffix(":tab") {
            currentParagraph.append("    ")
        }
    }

    func parser(_ parser: XMLParser, foundCharacters string: String) {
        if insideText {
            currentParagraph.append(string)
        }
    }

    func parser(_ parser: XMLParser, didEndElement elementName: String, namespaceURI: String?, qualifiedName qName: String?) {
        if elementName == "w:t" || elementName.hasSuffix(":t") {
            insideText = false
        } else if elementName == "w:p" || elementName.hasSuffix(":p") {
            let trimmed = currentParagraph.trimmingCharacters(in: .whitespacesAndNewlines)
            if !trimmed.isEmpty {
                paragraphs.append(trimmed)
            }
            currentParagraph = ""
        }
    }
}

struct WordPdfConverterSheet: View {
    @Environment(\.dismiss) private var dismiss

    enum ConvertMode: String, CaseIterable, Identifiable {
        case wordToPdf = "Word ← PDF"
        case pdfToWord = "PDF ← Word"
        var id: String { rawValue }
    }

    @State private var mode: ConvertMode = .wordToPdf
    @State private var showImporter = false
    @State private var isWorking = false
    @State private var statusText: String?
    @State private var errorText: String?
    @State private var outputURL: URL?

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    Picker("نوع التحويل", selection: $mode) {
                        ForEach(ConvertMode.allCases) { m in
                            Text(m.rawValue).tag(m)
                        }
                    }
                    .pickerStyle(.segmented)
                    .onChange(of: mode) { _, _ in
                        outputURL = nil
                        statusText = nil
                        errorText = nil
                    }

                    VStack(spacing: 12) {
                        Image(systemName: mode == .wordToPdf ? "doc.richtext.fill" : "doc.text.fill")
                            .font(.system(size: 38))
                            .foregroundStyle(QiyasTheme.gold)

                        Text(mode == .wordToPdf ? "تحويل Word إلى PDF" : "تحويل PDF إلى Word")
                            .font(.headline.bold())
                            .foregroundStyle(QiyasTheme.textPrimary)

                        Text(mode == .wordToPdf
                             ? "اختر ملف Word (.docx أو .txt) لتحويله فوراً إلى ملف PDF بدعم كامل للغة العربية."
                             : "اختر ملف PDF لتحويله إلى مستند Word (.docx) مع استخراج النصوص أو حفظ الصفحات المصوّرة.")
                            .font(.caption)
                            .foregroundStyle(QiyasTheme.textSecondary)
                            .multilineTextAlignment(.center)
                            .lineSpacing(4)

                        Button {
                            showImporter = true
                        } label: {
                            HStack(spacing: 8) {
                                if isWorking { ProgressView().tint(.white) }
                                Label("اختر الملف من الجهاز", systemImage: "folder.fill")
                            }
                            .font(.subheadline.bold())
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                        }
                        .buttonStyle(.borderedProminent)
                        .buttonBorderShape(.roundedRectangle(radius: 14))
                        .tint(QiyasTheme.quduratGreen)
                        .disabled(isWorking)
                    }
                    .padding(18)
                    .calmCard(accent: QiyasTheme.gold, cornerRadius: 20)

                    if let status = statusText {
                        Text(status)
                            .font(.caption.bold())
                            .foregroundStyle(QiyasTheme.success)
                            .padding(12)
                            .frame(maxWidth: .infinity)
                            .calmCard(accent: QiyasTheme.success, cornerRadius: 14)
                    }

                    if let err = errorText {
                        Text(err)
                            .font(.caption.bold())
                            .foregroundStyle(QiyasTheme.danger)
                            .padding(12)
                            .frame(maxWidth: .infinity)
                            .calmCard(accent: QiyasTheme.danger, cornerRadius: 14)
                    }

                    if let url = outputURL {
                        ShareLink(item: url) {
                            Label("حفظ ومشاركة الملف المحوّل", systemImage: "square.and.arrow.up.fill")
                                .font(.headline.bold())
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 12)
                        }
                        .buttonStyle(.borderedProminent)
                        .buttonBorderShape(.roundedRectangle(radius: 14))
                        .tint(QiyasTheme.gold)
                    }

                    Text("تتم المعالجة بالكامل محلياً على جهازك للحفاظ على خصوصية ملفاتك.")
                        .font(.caption2)
                        .foregroundStyle(QiyasTheme.textSecondary)
                }
                .padding(16)
            }
            .background(CalmAmbientBackground(accent: QiyasTheme.gold))
            .navigationTitle("محوّل Word ↔ PDF")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("إغلاق") { dismiss() }
                }
            }
            .fileImporter(
                isPresented: $showImporter,
                allowedContentTypes: allowedTypes,
                allowsMultipleSelection: false
            ) { result in
                handlePickedFile(result)
            }
        }
        .studyAppearance()
        .environment(\.layoutDirection, .rightToLeft)
    }

    private var allowedTypes: [UTType] {
        if mode == .pdfToWord { return [.pdf] }
        var types: [UTType] = [.plainText]
        if let docx = UTType(filenameExtension: "docx") {
            types.insert(docx, at: 0)
        }
        return types
    }

    private func handlePickedFile(_ result: Result<[URL], Error>) {
        errorText = nil
        statusText = nil
        outputURL = nil

        switch result {
        case .failure(let err):
            errorText = err.localizedDescription
        case .success(let urls):
            guard let url = urls.first else { return }
            isWorking = true
            Task {
                do {
                    let hasAccess = url.startAccessingSecurityScopedResource()
                    defer { if hasAccess { url.stopAccessingSecurityScopedResource() } }
                    let out = mode == .wordToPdf
                        ? try convertDocxToPdf(inputUrl: url)
                        : try convertPdfToDocx(inputUrl: url)
                    await MainActor.run {
                        outputURL = out
                        statusText = "تم تحويل الملف بنجاح: \(out.lastPathComponent)"
                        isWorking = false
                    }
                } catch {
                    await MainActor.run {
                        errorText = error.localizedDescription
                        isWorking = false
                    }
                }
            }
        }
    }

    private func convertDocxToPdf(inputUrl: URL) throws -> URL {
        let data = try Data(contentsOf: inputUrl)
        let paragraphs: [String]
        if inputUrl.pathExtension.lowercased() == "txt" {
            let txt = String(data: data, encoding: .utf8) ?? ""
            paragraphs = txt.components(separatedBy: .newlines).filter { !$0.trimmingCharacters(in: .whitespaces).isEmpty }
        } else {
            guard let xmlData = PureSwiftZipArchive.extractEntry(named: "word/document.xml", from: data) else {
                throw NSError(domain: "Conv", code: 1, userInfo: [NSLocalizedDescriptionKey: "تعذر قراءة محتوى ملف Word (.docx)."])
            }
            paragraphs = DocxWordXmlParser().parse(xmlData: xmlData)
        }

        let fullText = paragraphs.isEmpty ? "مستند فارغ" : paragraphs.joined(separator: "\n\n")
        let pageRect = CGRect(x: 0, y: 0, width: 595, height: 842)
        let margin: CGFloat = 44
        let textRect = CGRect(x: margin, y: margin, width: pageRect.width - margin * 2, height: pageRect.height - margin * 2)

        let pStyle = NSMutableParagraphStyle()
        pStyle.baseWritingDirection = .rightToLeft
        pStyle.alignment = .natural
        pStyle.lineSpacing = 5

        let attrs: [NSAttributedString.Key: Any] = [
            .font: UIFont.systemFont(ofSize: 13.5),
            .foregroundColor: UIColor.label,
            .paragraphStyle: pStyle
        ]
        let attrStr = NSAttributedString(string: fullText, attributes: attrs)
        let framesetter = CTFramesetterCreateWithAttributedString(attrStr)

        let outName = inputUrl.deletingPathExtension().lastPathComponent + ".pdf"
        let outUrl = FileManager.default.temporaryDirectory.appendingPathComponent(outName)

        let renderer = UIGraphicsPDFRenderer(bounds: pageRect)
        let pdfData = renderer.pdfData { ctx in
            var currentRange = CFRange(location: 0, length: 0)
            while currentRange.location < attrStr.length {
                ctx.beginPage()
                let cgCtx = ctx.cgContext
                cgCtx.saveGState()
                cgCtx.textMatrix = .identity
                cgCtx.translateBy(x: 0, y: pageRect.height)
                cgCtx.scaleBy(x: 1, y: -1)
                let path = CGMutablePath()
                let flippedRect = CGRect(x: textRect.minX, y: pageRect.height - textRect.maxY, width: textRect.width, height: textRect.height)
                path.addRect(flippedRect)
                let frame = CTFramesetterCreateFrame(framesetter, currentRange, path, nil)
                CTFrameDraw(frame, cgCtx)
                let visible = CTFrameGetVisibleStringRange(frame)
                cgCtx.restoreGState()
                if visible.length <= 0 { break }
                currentRange = CFRange(location: visible.location + visible.length, length: 0)
            }
        }
        try pdfData.write(to: outUrl, options: .atomic)
        return outUrl
    }

    private func convertPdfToDocx(inputUrl: URL) throws -> URL {
        guard let pdf = PDFDocument(url: inputUrl), pdf.pageCount > 0 else {
            throw NSError(domain: "Conv", code: 2, userInfo: [NSLocalizedDescriptionKey: "تعذر فتح ملف PDF."])
        }

        var zipEntries: [(path: String, data: Data)] = []
        var relsXmlParts: [String] = []
        var bodyParts: [String] = []
        var hasMedia = false

        func escXml(_ s: String) -> String {
            s.replacingOccurrences(of: "&", with: "&amp;")
             .replacingOccurrences(of: "<", with: "&lt;")
             .replacingOccurrences(of: ">", with: "&gt;")
             .replacingOccurrences(of: "\"", with: "&quot;")
        }

        for idx in 0..<pdf.pageCount {
            guard let page = pdf.page(at: idx) else { continue }
            let rawText = (page.string ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
            if rawText.replacingOccurrences(of: "\\s+", with: "", options: .regularExpression).count >= 12 {
                let lines = rawText.components(separatedBy: .newlines).map { $0.trimmingCharacters(in: .whitespaces) }.filter { !$0.isEmpty }
                for line in lines {
                    let isAr = line.range(of: "[\\u0600-\\u06FF]", options: .regularExpression) != nil
                    let pPr = isAr ? "<w:bidi/><w:jc w:val=\"right\"/>" : ""
                    let rPr = isAr ? "<w:rtl/>" : ""
                    bodyParts.append("<w:p><w:pPr>\(pPr)</w:pPr><w:r><w:rPr>\(rPr)</w:rPr><w:t xml:space=\"preserve\">\(escXml(line))</w:t></w:r></w:p>")
                }
            } else {
                let img = page.thumbnail(of: CGSize(width: 1190, height: 1684), for: .mediaBox)
                if let png = img.pngData() {
                    let pageNum = idx + 1
                    let mediaName = "page_\(pageNum).png"
                    zipEntries.append((path: "word/media/\(mediaName)", data: png))
                    hasMedia = true
                    let rId = "rIdImg\(pageNum)"
                    relsXmlParts.append("<Relationship Id=\"\(rId)\" Type=\"http://schemas.openxmlformats.org/officeDocument/2006/relationships/image\" Target=\"media/\(mediaName)\"/>")
                    let maxCx = 5486400
                    let cy = Int(Double(maxCx) * Double(img.size.height / max(1, img.size.width)))
                    bodyParts.append("<w:p><w:pPr><w:jc w:val=\"center\"/></w:pPr><w:r><w:drawing><wp:inline distT=\"0\" distB=\"0\" distL=\"0\" distR=\"0\"><wp:extent cx=\"\(maxCx)\" cy=\"\(cy)\"/><wp:docPr id=\"\(pageNum)\" name=\"Page\(pageNum)\"/><a:graphic xmlns:a=\"http://schemas.openxmlformats.org/drawingml/2006/main\"><a:graphicData uri=\"http://schemas.openxmlformats.org/drawingml/2006/picture\"><pic:pic xmlns:pic=\"http://schemas.openxmlformats.org/drawingml/2006/picture\"><pic:nvPicPr><pic:cNvPr id=\"\(pageNum)\" name=\"\(mediaName)\"/><pic:cNvPicPr/></pic:nvPicPr><pic:blipFill><a:blip r:embed=\"\(rId)\"/><a:stretch><a:fillRect/></a:stretch></pic:blipFill><pic:spPr><a:xfrm><a:off x=\"0\" y=\"0\"/><a:ext cx=\"\(maxCx)\" cy=\"\(cy)\"/></a:xfrm><a:prstGeom prst=\"rect\"><a:avLst/></a:prstGeom></pic:spPr></pic:pic></a:graphicData></a:graphic></wp:inline></w:drawing></w:r></w:p>")
                }
            }
            if idx + 1 < pdf.pageCount {
                bodyParts.append("<w:p><w:r><w:br w:type=\"page\"/></w:r></w:p>")
            }
        }

        let contentTypes = """
        <?xml version="1.0" encoding="UTF-8" standalone="yes"?>
        <Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">
          <Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>
          <Default Extension="xml" ContentType="application/xml"/>
          \(hasMedia ? "<Default Extension=\"png\" ContentType=\"image/png\"/>" : "")
          <Override PartName="/word/document.xml" ContentType="application/vnd.openxmlformats-officedocument.wordprocessingml.document.main+xml"/>
        </Types>
        """
        let rootRels = """
        <?xml version="1.0" encoding="UTF-8" standalone="yes"?>
        <Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
          <Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="word/document.xml"/>
        </Relationships>
        """
        let docRels = """
        <?xml version="1.0" encoding="UTF-8" standalone="yes"?>
        <Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
          \(relsXmlParts.joined(separator: "\n  "))
        </Relationships>
        """
        let docXml = """
        <?xml version="1.0" encoding="UTF-8" standalone="yes"?>
        <w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"
          xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships"
          xmlns:wp="http://schemas.openxmlformats.org/drawingml/2006/wordprocessingDrawing">
          <w:body>
            \(bodyParts.joined(separator: "\n    "))
            <w:sectPr>
              <w:pgSz w:w="11906" w:h="16838"/>
              <w:pgMar w:top="1080" w:right="1080" w:bottom="1080" w:left="1080"/>
              <w:bidi/>
            </w:sectPr>
          </w:body>
        </w:document>
        """

        zipEntries.append((path: "[Content_Types].xml", data: Data(contentTypes.utf8)))
        zipEntries.append((path: "_rels/.rels", data: Data(rootRels.utf8)))
        zipEntries.append((path: "word/_rels/document.xml.rels", data: Data(docRels.utf8)))
        zipEntries.append((path: "word/document.xml", data: Data(docXml.utf8)))

        let docxData = PureSwiftZipArchive.buildZip(entries: zipEntries)
        let outName = inputUrl.deletingPathExtension().lastPathComponent + ".docx"
        let outUrl = FileManager.default.temporaryDirectory.appendingPathComponent(outName)
        try docxData.write(to: outUrl, options: .atomic)
        return outUrl
    }
}

