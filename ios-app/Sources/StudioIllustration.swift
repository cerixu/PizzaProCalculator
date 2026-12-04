import SwiftUI

enum StudioIllustrationKind: Equatable {
    case pizza, fermentation, book, wheat
}

/// A small, hand-drawn mark built from layered ink strokes and flour-toned fills.
/// Kept in Canvas so it stays crisp, local, and lightweight in the offline app.
struct StudioIllustration: View {
    var kind: StudioIllustrationKind
    var size: CGFloat
    var animated = true
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var drifting = false

    var body: some View {
        ZStack {
            Circle()
                .fill(Palette.tomato.opacity(kind == .pizza ? 0.15 : 0.10))
                .frame(width: size * 0.86, height: size * 0.86)
            Circle()
                .stroke(Palette.gold.opacity(0.26), style: StrokeStyle(lineWidth: 0.8, dash: [2, 5]))
                .frame(width: size * 0.94, height: size * 0.94)
            Canvas { context, canvasSize in
                var drawing = context
                switch kind {
                case .pizza: drawPizza(in: &drawing, size: canvasSize, steam: animated && drifting && !reduceMotion)
                case .fermentation: drawFermentation(in: &drawing, size: canvasSize)
                case .book: drawBook(in: &drawing, size: canvasSize)
                case .wheat: drawWheat(in: &drawing, size: canvasSize)
                }
            }
            .padding(size * 0.08)
        }
        .frame(width: size, height: size)
        .offset(y: animated && drifting && !reduceMotion ? -2 : 0)
        .rotationEffect(.degrees(animated && drifting && !reduceMotion ? 0.8 : 0))
        .animation(reduceMotion || !animated ? nil : .easeInOut(duration: 3.2).repeatForever(autoreverses: true), value: drifting)
        .onAppear { drifting = animated && !reduceMotion }
        .onChange(of: reduceMotion) { _, value in drifting = animated && !value }
        .accessibilityHidden(true)
    }

    private func drawPizza(in context: inout GraphicsContext, size: CGSize, steam: Bool) {
        let center = CGPoint(x: size.width * 0.5, y: size.height * 0.54)
        let radius = min(size.width, size.height) * 0.43
        let crust = roughCircle(center: center, radius: radius, wobble: 2.4, seed: 1)
        context.fill(crust, with: .linearGradient(
            Gradient(colors: [Palette.dough.opacity(0.98), Palette.gold.opacity(0.72), Palette.dough.opacity(0.88)]),
            startPoint: CGPoint(x: center.x - radius, y: center.y - radius),
            endPoint: CGPoint(x: center.x + radius, y: center.y + radius)
        ))
        context.stroke(crust, with: .color(Palette.dough.opacity(0.95)), style: StrokeStyle(lineWidth: 2.3, lineCap: .round, lineJoin: .round))

        let sauce = roughCircle(center: center, radius: radius * 0.76, wobble: 2, seed: 4)
        context.fill(sauce, with: .color(Palette.berry.opacity(0.58)))
        context.stroke(sauce, with: .color(Palette.tomatoPale.opacity(0.42)), style: StrokeStyle(lineWidth: 1.5, lineCap: .round))

        // Uneven cheese islands leave the sauce visible and give the mark a pencil-and-paper feel.
        let cheesePatches: [(CGFloat, CGFloat, CGFloat, CGFloat, CGFloat)] = [
            (0.32, 0.40, 0.20, 0.10, -18), (0.62, 0.34, 0.17, 0.10, 22),
            (0.73, 0.57, 0.19, 0.11, -9), (0.43, 0.70, 0.20, 0.10, 14),
            (0.27, 0.59, 0.15, 0.10, 29), (0.55, 0.52, 0.19, 0.11, -24)
        ]
        for (x, y, w, h, rotation) in cheesePatches {
            let rect = CGRect(x: size.width * (x - w / 2), y: size.height * (y - h / 2), width: size.width * w, height: size.height * h)
            var patch = Path(ellipseIn: rect)
            patch = patch.applying(CGAffineTransform(translationX: -rect.midX, y: -rect.midY)
                .rotated(by: rotation * .pi / 180)
                .translatedBy(x: rect.midX, y: rect.midY))
            context.fill(patch, with: .color(Palette.text.opacity(0.84)))
        }

        let toppings: [(CGFloat, CGFloat, CGFloat)] = [(0.38, 0.53, 0.063), (0.64, 0.43, 0.057), (0.58, 0.68, 0.061), (0.28, 0.70, 0.047)]
        for (x, y, r) in toppings {
            let pepperoniCenter = CGPoint(x: size.width * x, y: size.height * y)
            let pepperoni = roughCircle(center: pepperoniCenter, radius: size.width * r, wobble: 1.1, seed: Int(x * 100))
            context.fill(pepperoni, with: .color(Palette.tomatoPale.opacity(0.90)))
            context.stroke(pepperoni, with: .color(Palette.tomato.opacity(0.76)), style: StrokeStyle(lineWidth: 1.2))
            let highlight = Path(ellipseIn: CGRect(x: pepperoniCenter.x - 1.4, y: pepperoniCenter.y - 1.3, width: 3, height: 2))
            context.fill(highlight, with: .color(Palette.text.opacity(0.5)))
        }

        let leaves: [(CGFloat, CGFloat, CGFloat)] = [(0.49, 0.34, -0.7), (0.71, 0.67, 0.8), (0.35, 0.48, 0.25)]
        for (x, y, angle) in leaves {
            drawLeaf(in: &context, center: CGPoint(x: size.width * x, y: size.height * y), scale: size.width * 0.10, angle: angle)
        }

        let charMarks: [(CGFloat, CGFloat, CGFloat)] = [(0.49, 0.24, 1.2), (0.66, 0.76, 1.0), (0.23, 0.47, 1.1), (0.77, 0.44, 1.3), (0.48, 0.83, 1.0)]
        for (x, y, r) in charMarks {
            let mark = Path(ellipseIn: CGRect(x: size.width * x, y: size.height * y, width: r * 2, height: r * 1.4))
            context.fill(mark, with: .color(Palette.tomato.opacity(0.62)))
        }

        // Three fine steam strokes move just a little; they don't compete with the recipe controls.
        if steam {
            let steamOffsets: [CGFloat] = [-5, 0, 5]
            for offset in steamOffsets {
                var wisp = Path()
                let x = center.x + offset
                wisp.move(to: CGPoint(x: x, y: center.y - radius - 5))
                wisp.addCurve(to: CGPoint(x: x + 1, y: center.y - radius - 14), control1: CGPoint(x: x - 5, y: center.y - radius - 8), control2: CGPoint(x: x + 5, y: center.y - radius - 11))
                context.stroke(wisp, with: .color(Palette.dough.opacity(0.45)), style: StrokeStyle(lineWidth: 1.1, lineCap: .round))
            }
        }
    }

    private func drawFermentation(in context: inout GraphicsContext, size: CGSize) {
        let bounds = CGRect(origin: .zero, size: size)
        var tray = Path(roundedRect: bounds.insetBy(dx: size.width * 0.12, dy: size.height * 0.19), cornerRadius: size.width * 0.13)
        context.fill(tray, with: .color(Palette.surface.opacity(0.92)))
        context.stroke(tray, with: .color(Palette.dough.opacity(0.75)), style: StrokeStyle(lineWidth: 1.7, lineCap: .round, lineJoin: .round))
        tray = Path()
        tray.move(to: CGPoint(x: size.width * 0.25, y: size.height * 0.65))
        tray.addCurve(to: CGPoint(x: size.width * 0.78, y: size.height * 0.36), control1: CGPoint(x: size.width * 0.43, y: size.height * 0.58), control2: CGPoint(x: size.width * 0.50, y: size.height * 0.43))
        context.stroke(tray, with: .color(Palette.chalkBlue), style: StrokeStyle(lineWidth: 2.4, lineCap: .round))
        let curvePoints: [(CGFloat, CGFloat)] = [(0.27, 0.64), (0.49, 0.51), (0.78, 0.36)]
        for (x, y) in curvePoints {
            let point = Path(ellipseIn: CGRect(x: size.width * x - 2.6, y: size.height * y - 2.6, width: 5.2, height: 5.2))
            context.fill(point, with: .color(Palette.text))
        }
        var divider = Path()
        divider.move(to: CGPoint(x: size.width * 0.2, y: size.height * 0.76))
        divider.addLine(to: CGPoint(x: size.width * 0.8, y: size.height * 0.76))
        context.stroke(divider, with: .color(Palette.gold.opacity(0.58)), style: StrokeStyle(lineWidth: 1, dash: [2, 4]))
    }

    private func drawBook(in context: inout GraphicsContext, size: CGSize) {
        let rect = CGRect(x: size.width * 0.22, y: size.height * 0.17, width: size.width * 0.56, height: size.height * 0.66)
        var cover = Path(roundedRect: rect, cornerRadius: size.width * 0.08)
        context.fill(cover, with: .color(Palette.tomato.opacity(0.7)))
        context.stroke(cover, with: .color(Palette.dough.opacity(0.85)), style: StrokeStyle(lineWidth: 1.7, lineCap: .round))
        var spine = Path()
        spine.move(to: CGPoint(x: rect.minX + size.width * 0.12, y: rect.minY + 2))
        spine.addLine(to: CGPoint(x: rect.minX + size.width * 0.12, y: rect.maxY - 2))
        context.stroke(spine, with: .color(Palette.gold), style: StrokeStyle(lineWidth: 1.3, lineCap: .round))
        for row in 0..<3 {
            var line = Path()
            let y = rect.minY + size.height * (0.25 + CGFloat(row) * 0.13)
            line.move(to: CGPoint(x: rect.minX + size.width * 0.22, y: y))
            line.addQuadCurve(to: CGPoint(x: rect.maxX - size.width * 0.1, y: y + 1), control: CGPoint(x: rect.midX, y: y - 1.5))
            context.stroke(line, with: .color(Palette.text.opacity(0.66)), style: StrokeStyle(lineWidth: 1, lineCap: .round))
        }
    }

    private func drawWheat(in context: inout GraphicsContext, size: CGSize) {
        var stem = Path()
        stem.move(to: CGPoint(x: size.width * 0.48, y: size.height * 0.88))
        stem.addCurve(to: CGPoint(x: size.width * 0.57, y: size.height * 0.15), control1: CGPoint(x: size.width * 0.46, y: size.height * 0.6), control2: CGPoint(x: size.width * 0.63, y: size.height * 0.36))
        context.stroke(stem, with: .color(Palette.dough), style: StrokeStyle(lineWidth: 1.8, lineCap: .round))
        for index in 0..<5 {
            let fraction = CGFloat(index)
            let y = size.height * (0.26 + fraction * 0.115)
            let side: CGFloat = index.isMultiple(of: 2) ? 1 : -1
            let directions: [CGFloat] = [-1, 1]
            for direction in directions {
                let center = CGPoint(x: size.width * 0.53 + direction * size.width * 0.105, y: y + direction * size.height * 0.027)
                let grain = CGRect(x: center.x - size.width * 0.045, y: center.y - size.height * 0.055, width: size.width * 0.09, height: size.height * 0.11)
                var kernel = Path(ellipseIn: grain)
                kernel = kernel.applying(CGAffineTransform(translationX: -center.x, y: -center.y)
                    .rotated(by: side * 0.35)
                    .translatedBy(x: center.x, y: center.y))
                context.fill(kernel, with: .color(index.isMultiple(of: 2) ? Palette.gold.opacity(0.8) : Palette.dough.opacity(0.85)))
                context.stroke(kernel, with: .color(Palette.dough.opacity(0.8)), style: StrokeStyle(lineWidth: 0.7))
            }
        }
        let leaves: [(CGFloat, CGFloat)] = [(0.29, 0.78), (0.69, 0.66), (0.31, 0.56)]
        for (x, y) in leaves {
            var leaf = Path()
            leaf.move(to: CGPoint(x: size.width * 0.49, y: size.height * y))
            leaf.addQuadCurve(to: CGPoint(x: size.width * x, y: size.height * (y - 0.12)), control: CGPoint(x: size.width * (x - 0.03), y: size.height * (y - 0.17)))
            context.stroke(leaf, with: .color(Palette.chalkBlue.opacity(0.75)), style: StrokeStyle(lineWidth: 1.1, lineCap: .round))
        }
    }

    private func drawLeaf(in context: inout GraphicsContext, center: CGPoint, scale: CGFloat, angle: CGFloat) {
        var leaf = Path()
        leaf.move(to: CGPoint(x: center.x - scale, y: center.y))
        leaf.addQuadCurve(to: CGPoint(x: center.x + scale, y: center.y), control: CGPoint(x: center.x, y: center.y - scale * 1.25))
        leaf.addQuadCurve(to: CGPoint(x: center.x - scale, y: center.y), control: CGPoint(x: center.x, y: center.y + scale * 1.25))
        let transform = CGAffineTransform(translationX: -center.x, y: -center.y)
            .rotated(by: angle)
            .translatedBy(x: center.x, y: center.y)
        leaf = leaf.applying(transform)
        context.fill(leaf, with: .color(Palette.chalkBlue.opacity(0.88)))
        context.stroke(leaf, with: .color(Palette.background.opacity(0.56)), style: StrokeStyle(lineWidth: 0.8, lineCap: .round))
        var vein = Path()
        vein.move(to: CGPoint(x: center.x - scale * 0.74, y: center.y))
        vein.addLine(to: CGPoint(x: center.x + scale * 0.74, y: center.y))
        context.stroke(vein.applying(transform), with: .color(Palette.text.opacity(0.62)), style: StrokeStyle(lineWidth: 0.75, lineCap: .round))
    }

    private func roughCircle(center: CGPoint, radius: CGFloat, wobble: CGFloat, seed: Int) -> Path {
        var path = Path()
        let steps = 72
        for step in 0...steps {
            let angle = Double(step) / Double(steps) * .pi * 2
            let variation = sin(angle * 5 + Double(seed)) * wobble + cos(angle * 9 + Double(seed) * 0.7) * wobble * 0.42
            let point = CGPoint(x: center.x + CGFloat(cos(angle)) * (radius + variation), y: center.y + CGFloat(sin(angle)) * (radius + variation * 0.8))
            if step == 0 { path.move(to: point) } else { path.addLine(to: point) }
        }
        path.closeSubpath()
        return path
    }
}

struct StudioTabGlyph: View {
    var kind: StudioIllustrationKind
    var selected: Bool
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private var ink: Color { selected ? Palette.dough : Palette.secondary }

    var body: some View {
        Canvas { context, size in
            var drawing = context
            switch kind {
            case .pizza: drawDough(in: &drawing, size: size)
            case .fermentation: drawCurve(in: &drawing, size: size)
            case .book: drawBook(in: &drawing, size: size)
            case .wheat: drawWheat(in: &drawing, size: size)
            }
        }
        .frame(width: 25, height: 25)
        .scaleEffect(selected ? 1.1 : 1)
        .animation(reduceMotion ? nil : .spring(response: 0.28, dampingFraction: 0.62), value: selected)
        .accessibilityHidden(true)
    }

    private func drawDough(in context: inout GraphicsContext, size: CGSize) {
        let centers = [CGPoint(x: 8, y: 8), CGPoint(x: 17, y: 8), CGPoint(x: 8, y: 17), CGPoint(x: 17, y: 17)]
        for (index, center) in centers.enumerated() {
            let radius: CGFloat = index == 1 ? 3.4 : 3.1
            let ball = roughCircle(center: center, radius: radius, wobble: 0.45, seed: index + 2)
            context.fill(ball, with: .color(index.isMultiple(of: 2) ? ink : Palette.tomatoPale.opacity(selected ? 0.9 : 0.72)))
        }
    }

    private func drawCurve(in context: inout GraphicsContext, size: CGSize) {
        var line = Path()
        line.move(to: CGPoint(x: 3.5, y: 19.5))
        line.addCurve(to: CGPoint(x: 21, y: 5), control1: CGPoint(x: 9, y: 19), control2: CGPoint(x: 12, y: 8))
        context.stroke(line, with: .color(ink), style: StrokeStyle(lineWidth: 1.8, lineCap: .round))
        for point in [CGPoint(x: 4, y: 19), CGPoint(x: 12, y: 13), CGPoint(x: 21, y: 5)] {
            let mark = Path(ellipseIn: CGRect(x: point.x - 1.7, y: point.y - 1.7, width: 3.4, height: 3.4))
            context.fill(mark, with: .color(Palette.berry))
            context.stroke(mark, with: .color(ink), lineWidth: 0.8)
        }
    }

    private func drawBook(in context: inout GraphicsContext, size: CGSize) {
        var pages = Path()
        pages.move(to: CGPoint(x: 3.5, y: 5))
        pages.addQuadCurve(to: CGPoint(x: 12.5, y: 7), control: CGPoint(x: 7, y: 3.5))
        pages.addLine(to: CGPoint(x: 12.5, y: 21))
        pages.addQuadCurve(to: CGPoint(x: 3.5, y: 19), control: CGPoint(x: 7, y: 17.5))
        pages.closeSubpath()
        pages.move(to: CGPoint(x: 12.5, y: 7))
        pages.addQuadCurve(to: CGPoint(x: 21.5, y: 5), control: CGPoint(x: 18, y: 3.5))
        pages.addLine(to: CGPoint(x: 21.5, y: 19))
        pages.addQuadCurve(to: CGPoint(x: 12.5, y: 21), control: CGPoint(x: 17, y: 17.5))
        context.stroke(pages, with: .color(ink), style: StrokeStyle(lineWidth: 1.5, lineCap: .round, lineJoin: .round))
        var spine = Path()
        spine.move(to: CGPoint(x: 12.5, y: 7))
        spine.addLine(to: CGPoint(x: 12.5, y: 21))
        context.stroke(spine, with: .color(Palette.berry), style: StrokeStyle(lineWidth: 1.3, lineCap: .round))
    }

    private func drawWheat(in context: inout GraphicsContext, size: CGSize) {
        var stem = Path()
        stem.move(to: CGPoint(x: 8, y: 22))
        stem.addCurve(to: CGPoint(x: 17, y: 3), control1: CGPoint(x: 7, y: 13), control2: CGPoint(x: 18, y: 9))
        context.stroke(stem, with: .color(ink), style: StrokeStyle(lineWidth: 1.3, lineCap: .round))
        for (index, direction) in [CGFloat(-1), CGFloat(1), -1, 1, -1].enumerated() {
            let y = CGFloat(7 + index * 3)
            let center = CGPoint(x: 12.5 + direction * 3.1, y: y)
            let seed = Path(ellipseIn: CGRect(x: center.x - 1.2, y: center.y - 2, width: 2.4, height: 4))
            context.fill(seed, with: .color(index.isMultiple(of: 2) ? Palette.gold : ink))
        }
    }

    private func roughCircle(center: CGPoint, radius: CGFloat, wobble: CGFloat, seed: Int) -> Path {
        var path = Path()
        for step in 0...24 {
            let angle = Double(step) / 24 * .pi * 2
            let variation = sin(angle * 4 + Double(seed)) * wobble
            let point = CGPoint(x: center.x + CGFloat(cos(angle)) * (radius + variation), y: center.y + CGFloat(sin(angle)) * (radius + variation))
            if step == 0 { path.move(to: point) } else { path.addLine(to: point) }
        }
        path.closeSubpath()
        return path
    }
}
