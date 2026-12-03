import SwiftUI

enum Palette {
    static let background = Color(red: 0.055, green: 0.063, blue: 0.055)
    static let surface = Color(red: 0.105, green: 0.112, blue: 0.096)
    static let raised = Color(red: 0.145, green: 0.149, blue: 0.125)
    static let line = Color(red: 0.285, green: 0.284, blue: 0.238)
    static let text = Color(red: 0.93, green: 0.90, blue: 0.81)
    static let secondary = Color(red: 0.68, green: 0.67, blue: 0.59)
    static let muted = Color(red: 0.48, green: 0.48, blue: 0.41)
    static let tomato = Color(red: 0.88, green: 0.39, blue: 0.27)
    static let tomatoPale = Color(red: 0.96, green: 0.61, blue: 0.43)
    static let dough = Color(red: 0.91, green: 0.78, blue: 0.57)
    static let basil = Color(red: 0.68, green: 0.74, blue: 0.52)
    static let chalkBlue = Color(red: 0.62, green: 0.75, blue: 0.76)
    static let graphite = Color(red: 0.22, green: 0.23, blue: 0.19)
    static let gold = Color(red: 0.83, green: 0.66, blue: 0.40)
    static let serif = Font.system(.title, design: .serif)
}

extension View {
    func labCard(padding inset: CGFloat = 16) -> some View {
        self.padding(inset)
            .background(Palette.surface, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .stroke(Palette.line.opacity(0.7), lineWidth: 0.7)
            }
    }

    func sectionEyebrow() -> some View {
        font(.system(size: 10, weight: .semibold, design: .rounded))
            .tracking(1.6)
            .foregroundStyle(Palette.secondary)
    }
}

struct AppBrand: View {
    var compact = false
    var body: some View {
        HStack(spacing: 9) {
            ZStack {
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .fill(Palette.raised)
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(Palette.line, lineWidth: 0.7))
                Image(systemName: "flame")
                    .font(.system(size: 17, weight: .medium))
                    .foregroundStyle(Palette.tomatoPale)
                    .symbolRenderingMode(.hierarchical)
            }
            .frame(width: 34, height: 34)
            VStack(alignment: .leading, spacing: 2) {
                (Text("PIZZA") + Text("LAB").foregroundColor(Palette.tomatoPale))
                    .font(.system(size: 12, weight: .heavy, design: .rounded))
                    .tracking(1.4)
                if !compact {
                    Text("IMPASTO · A CASA")
                        .font(.system(size: 7, weight: .bold, design: .rounded))
                        .tracking(1.7)
                        .foregroundStyle(Palette.muted)
                }
            }
        }
    }
}

struct ScreenHeader: View {
    var kicker: String
    var title: String
    var subtitle: String
    var art: Bool = false
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 8) {
                Text(kicker.uppercased())
                    .sectionEyebrow()
                Rectangle().fill(Palette.tomato.opacity(0.8)).frame(width: 20, height: 1)
                Text("PIZZA · RZEMIOSŁO")
                    .font(.system(size: 8, weight: .medium, design: .rounded))
                    .tracking(1.1)
                    .foregroundStyle(Palette.muted)
            }
            HStack(alignment: .center, spacing: 0) {
                VStack(alignment: .leading, spacing: 8) {
                    Text(title)
                        .font(.system(size: 35, weight: .regular, design: .serif))
                        .tracking(-0.9)
                        .lineSpacing(-3)
                        .foregroundStyle(Palette.text)
                        .fixedSize(horizontal: false, vertical: true)
                    Text(subtitle)
                        .font(.system(size: 13, weight: .regular, design: .rounded))
                        .foregroundStyle(Palette.secondary)
                        .lineSpacing(3)
                        .fixedSize(horizontal: false, vertical: true)
                }
                if art {
                    Spacer(minLength: 0)
                    PizzaSketch()
                        .frame(width: 112, height: 112)
                        .padding(.leading, 7)
                        .accessibilityLabel("Kredkowa ilustracja pizzy")
                }
            }
        }
        .padding(.top, 12)
        .padding(.bottom, 7)
    }
}

struct PizzaSketch: View {
    var body: some View {
        Canvas { context, size in
            let center = CGPoint(x: size.width * 0.51, y: size.height * 0.51)
            let radius = min(size.width, size.height) * 0.43
            let crust = roughCircle(center: center, radius: radius, seed: 1)
            let cheese = roughCircle(center: center, radius: radius * 0.76, seed: 3)
            let shadow = roughCircle(center: CGPoint(x: center.x + 2, y: center.y + 4), radius: radius * 1.02, seed: 2)
            context.fill(shadow, with: .color(.black.opacity(0.3)))
            context.fill(crust, with: .radialGradient(
                Gradient(colors: [Palette.dough.opacity(0.88), Palette.gold, Palette.tomato.opacity(0.75)]),
                center: CGPoint(x: center.x - radius * 0.22, y: center.y - radius * 0.28),
                startRadius: 1, endRadius: radius * 1.35
            ))
            context.fill(cheese, with: .radialGradient(
                Gradient(colors: [Color(red: 0.96, green: 0.86, blue: 0.67), Palette.dough.opacity(0.93)]),
                center: CGPoint(x: center.x - 12, y: center.y - 17),
                startRadius: 1, endRadius: radius
            ))
            var outline = context
            outline.translateBy(x: 0.7, y: 1.1)
            outline.stroke(crust, with: .color(Palette.dough.opacity(0.75)), lineWidth: 1.6)
            outline.stroke(cheese, with: .color(Palette.graphite.opacity(0.6)), lineWidth: 0.8)
            context.stroke(crust, with: .color(Palette.graphite.opacity(0.8)), lineWidth: 0.7)

            let toppings: [(CGFloat, CGFloat, CGFloat)] = [
                (-0.43,-0.23,0.12),(-0.02,-0.50,0.12),(0.43,-0.20,0.13),
                (0.25,0.33,0.13),(-0.32,0.39,0.11),(0.02,0.04,0.13)
            ]
            for (index, item) in toppings.enumerated() {
                let point = CGPoint(x: center.x + radius * item.0, y: center.y + radius * item.1)
                let r = radius * item.2
                let tomato = roughCircle(center: point, radius: r, seed: index + 10)
                context.fill(tomato, with: .color(Palette.tomato.opacity(0.82)))
                context.stroke(tomato, with: .color(Palette.tomatoPale.opacity(0.75)), lineWidth: 0.75)
                let highlight = Path(ellipseIn: CGRect(x: point.x-r*0.42, y: point.y-r*0.32, width: r*0.55, height: r*0.28))
                context.fill(highlight, with: .color(Palette.tomatoPale.opacity(0.34)))
            }
            let leaves: [(CGFloat, CGFloat)] = [(-0.18,-0.27),(0.40,0.18),(-0.03,0.48)]
            for leaf in leaves {
                let point = CGPoint(x: center.x + radius * leaf.0, y: center.y + radius * leaf.1)
                var path = Path()
                path.move(to: point)
                path.addQuadCurve(to: CGPoint(x: point.x + radius * 0.22, y: point.y - radius * 0.13),
                                  control: CGPoint(x: point.x + radius * 0.08, y: point.y - radius * 0.30))
                path.addQuadCurve(to: point, control: CGPoint(x: point.x + radius * 0.32, y: point.y + radius * 0.01))
                context.fill(path, with: .color(Palette.basil.opacity(0.88)))
                context.stroke(path, with: .color(Palette.graphite.opacity(0.75)), lineWidth: 0.65)
                var vein = Path()
                vein.move(to: point)
                vein.addLine(to: CGPoint(x: point.x + radius * 0.2, y: point.y - radius * 0.12))
                context.stroke(vein, with: .color(Palette.dough.opacity(0.66)), lineWidth: 0.55)
            }
            for i in 0..<70 {
                let x = pseudo(i * 17 + 3)
                let y = pseudo(i * 31 + 7)
                let dx = (x - 0.5) * 2
                let dy = (y - 0.5) * 2
                guard dx * dx + dy * dy < 0.54 else { continue }
                let point = CGPoint(x: center.x + dx * radius * 0.73, y: center.y + dy * radius * 0.73)
                let length = 1.1 + CGFloat(pseudo(i * 41)) * 2.0
                var fleck = Path()
                fleck.move(to: point)
                fleck.addLine(to: CGPoint(x: point.x + length, y: point.y + length * 0.28))
                context.stroke(fleck, with: .color(i.isMultiple(of: 3) ? Palette.graphite.opacity(0.2) : Palette.text.opacity(0.2)), lineWidth: 0.65)
            }
            for i in 0..<20 {
                let angle = Double(i) * .pi / 10
                let inner = radius * 0.81
                let outer = radius * (0.88 + CGFloat(pseudo(i * 13)) * 0.07)
                var hatch = Path()
                hatch.move(to: CGPoint(x: center.x + cos(angle) * inner, y: center.y + sin(angle) * inner))
                hatch.addLine(to: CGPoint(x: center.x + cos(angle) * outer, y: center.y + sin(angle) * outer))
                context.stroke(hatch, with: .color(Palette.graphite.opacity(0.38)), lineWidth: 0.8)
            }
        }
        .rotationEffect(.degrees(-9))
        .shadow(color: .black.opacity(0.24), radius: 8, x: 2, y: 5)
    }

    private func roughCircle(center: CGPoint, radius: CGFloat, seed: Int) -> Path {
        var path = Path()
        for i in 0...100 {
            let angle = Double(i) / 100 * .pi * 2
            let wobble = 1 + sin(Double(i) * 0.51 + Double(seed)) * 0.018 + cos(Double(i) * 0.18 + Double(seed)) * 0.012
            let p = CGPoint(x: center.x + cos(angle) * radius * wobble, y: center.y + sin(angle) * radius * wobble)
            if i == 0 { path.move(to: p) } else { path.addLine(to: p) }
        }
        path.closeSubpath()
        return path
    }

    private func pseudo(_ seed: Int) -> CGFloat {
        let x = sin(Double(seed) * 12.9898) * 43758.5453
        return CGFloat(x - floor(x))
    }
}

