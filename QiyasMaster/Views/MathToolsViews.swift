import SwiftUI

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
