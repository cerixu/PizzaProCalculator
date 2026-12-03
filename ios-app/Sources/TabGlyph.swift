import SwiftUI

/// Small, hand-drawn marks made for PizzaLab's tab bar.
struct TabGlyph: View {
    enum Kind { case dough, fermentation, knowledge, flour }
    var kind: Kind

    var body: some View {
        Canvas { context, size in
            let sx = size.width / 24
            let sy = size.height / 24
            var drawing = context
            drawing.scaleBy(x: sx, y: sy)
            let ink = Palette.dough
            let accent = Palette.tomatoPale
            let green = Palette.basil
            func stroke(_ path: Path, _ color: Color = ink, _ width: CGFloat = 1.65) {
                drawing.stroke(path, with: .color(color), style: StrokeStyle(lineWidth: width, lineCap: .round, lineJoin: .round))
            }
            func fill(_ path: Path, _ color: Color) { drawing.fill(path, with: .color(color)) }

            switch kind {
            case .dough:
                var slice = Path()
                slice.move(to: CGPoint(x: 4.2, y: 4.2))
                slice.addQuadCurve(to: CGPoint(x: 20.1, y: 18.4), control: CGPoint(x: 15.6, y: 22.0))
                slice.addQuadCurve(to: CGPoint(x: 3.2, y: 8.2), control: CGPoint(x: 1.8, y: 6.1))
                slice.addQuadCurve(to: CGPoint(x: 4.2, y: 4.2), control: CGPoint(x: 3.2, y: 4.4))
                fill(slice, Palette.tomato.opacity(0.35))
                stroke(slice, ink, 1.35)
                var crust = Path()
                crust.move(to: CGPoint(x: 4.1, y: 4.4))
                crust.addQuadCurve(to: CGPoint(x: 3.5, y: 8.0), control: CGPoint(x: 2.8, y: 5.2))
                stroke(crust, accent, 2.7)
                let toppings: [(CGFloat, CGFloat, CGFloat)] = [(7.6, 8.1, 1.5), (11.8, 11.6, 1.25), (15.8, 15.1, 1.35)]
                for (x, y, r) in toppings {
                    let dot = Path(ellipseIn: CGRect(x: x-r, y: y-r, width: r*2, height: r*2))
                    fill(dot, accent)
                }
                var basilLeaf = Path()
                basilLeaf.move(to: CGPoint(x: 12.0, y: 7.3))
                basilLeaf.addQuadCurve(to: CGPoint(x: 14.6, y: 9.0), control: CGPoint(x: 14.3, y: 6.7))
                basilLeaf.addQuadCurve(to: CGPoint(x: 12.0, y: 7.3), control: CGPoint(x: 12.5, y: 9.3))
                fill(basilLeaf, green)
                stroke(basilLeaf, green, 0.8)

            case .fermentation:
                var axes = Path()
                axes.move(to: CGPoint(x: 4, y: 4)); axes.addLine(to: CGPoint(x: 4, y: 20)); axes.addLine(to: CGPoint(x: 21, y: 20))
                stroke(axes, ink, 1.45)
                var curve = Path()
                curve.move(to: CGPoint(x: 6.4, y: 16.8))
                curve.addCurve(to: CGPoint(x: 18.8, y: 6.0), control1: CGPoint(x: 9.7, y: 15.8), control2: CGPoint(x: 12.0, y: 5.0))
                stroke(curve, accent, 2.0)
                let nodes: [(CGFloat, CGFloat)] = [(6.4,16.8),(10.1,13.3),(14.6,8.2),(18.8,6.0)]
                for (x, y) in nodes {
                    let node = Path(ellipseIn: CGRect(x: x-1.1, y: y-1.1, width: 2.2, height: 2.2))
                    fill(node, green)
                    stroke(node, Palette.background, 0.55)
                }

            case .knowledge:
                var pages = Path()
                pages.move(to: CGPoint(x: 12, y: 19.8))
                pages.addCurve(to: CGPoint(x: 3.8, y: 5.0), control1: CGPoint(x: 5.1, y: 18.1), control2: CGPoint(x: 4.2, y: 6.0))
                pages.addQuadCurve(to: CGPoint(x: 11.5, y: 7.2), control: CGPoint(x: 8.5, y: 4.2))
                pages.addLine(to: CGPoint(x: 12, y: 19.8))
                pages.move(to: CGPoint(x: 12, y: 19.8))
                pages.addCurve(to: CGPoint(x: 20.2, y: 5.0), control1: CGPoint(x: 18.9, y: 18.1), control2: CGPoint(x: 19.8, y: 6.0))
                pages.addQuadCurve(to: CGPoint(x: 12.5, y: 7.2), control: CGPoint(x: 15.5, y: 4.2))
                pages.addLine(to: CGPoint(x: 12, y: 19.8))
                fill(pages, Palette.gold.opacity(0.17))
                stroke(pages, ink, 1.45)
                var pageLines = Path()
                pageLines.move(to: CGPoint(x: 6.0, y: 9)); pageLines.addQuadCurve(to: CGPoint(x: 10, y: 10.2), control: CGPoint(x: 8, y: 8.6))
                pageLines.move(to: CGPoint(x: 6.5, y: 12)); pageLines.addQuadCurve(to: CGPoint(x: 10.2, y: 13), control: CGPoint(x: 8, y: 11.8))
                pageLines.move(to: CGPoint(x: 18, y: 9)); pageLines.addQuadCurve(to: CGPoint(x: 14, y: 10.2), control: CGPoint(x: 16, y: 8.6))
                pageLines.move(to: CGPoint(x: 17.5, y: 12)); pageLines.addQuadCurve(to: CGPoint(x: 13.8, y: 13), control: CGPoint(x: 16, y: 11.8))
                stroke(pageLines, accent, 0.9)
                var spine = Path(); spine.move(to: CGPoint(x: 12, y: 8)); spine.addLine(to: CGPoint(x: 12, y: 19.5))
                stroke(spine, accent, 1.1)

            case .flour:
                var stem = Path()
                stem.move(to: CGPoint(x: 12, y: 21)); stem.addCurve(to: CGPoint(x: 12, y: 3), control1: CGPoint(x: 14, y: 14), control2: CGPoint(x: 9, y: 8))
                stroke(stem, green, 1.5)
                let grains: [(CGFloat, CGFloat, CGFloat)] = [(9.3,7.0,-1.0),(14.6,9.3,1.0),(8.8,11.3,-1.0),(15.1,13.5,1.0),(9.1,15.7,-1.0)]
                for (x, y, side) in grains {
                    var grain = Path()
                    grain.move(to: CGPoint(x: 12, y: y+1.6))
                    grain.addQuadCurve(to: CGPoint(x: x, y: y-1.6), control: CGPoint(x: x+side*1.1, y: y-1.7))
                    grain.addQuadCurve(to: CGPoint(x: 12, y: y+1.6), control: CGPoint(x: x+side*1.0, y: y+0.9))
                    fill(grain, Palette.gold.opacity(0.38))
                    stroke(grain, ink.opacity(0.85), 0.85)
                }
                var awn = Path(); awn.move(to: CGPoint(x: 12.0, y: 5.4)); awn.addLine(to: CGPoint(x: 9.7, y: 2.6)); awn.move(to: CGPoint(x: 12.3, y: 5.8)); awn.addLine(to: CGPoint(x: 14.3, y: 2.7))
                stroke(awn, green, 1.0)
            }
        }
        .frame(width: 23, height: 23)
        .accessibilityHidden(true)
    }
}
