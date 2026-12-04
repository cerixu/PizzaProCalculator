import SwiftUI

enum Palette {
    // Odcienie wypieku: węgiel, mąka i przygaszona czerwień sosu.
    static let background = Color(red: 0.043, green: 0.040, blue: 0.040)
    static let surface = Color(red: 0.079, green: 0.073, blue: 0.074)
    static let raised = Color(red: 0.125, green: 0.115, blue: 0.115)
    static let line = Color(red: 0.25, green: 0.22, blue: 0.22)
    static let text = Color(red: 0.94, green: 0.91, blue: 0.85)
    static let secondary = Color(red: 0.73, green: 0.70, blue: 0.67)
    static let muted = Color(red: 0.55, green: 0.52, blue: 0.51)
    static let tomato = Color(red: 0.34, green: 0.15, blue: 0.18)
    static let tomatoPale = Color(red: 0.74, green: 0.40, blue: 0.43)
    static let berry = Color(red: 0.66, green: 0.32, blue: 0.38)
    static let dough = Color(red: 0.88, green: 0.81, blue: 0.69)
    static let basil = Color(red: 0.53, green: 0.61, blue: 0.64)
    static let chalkBlue = Color(red: 0.55, green: 0.68, blue: 0.73)
    static let graphite = Color(red: 0.14, green: 0.13, blue: 0.13)
    static let gold = Color(red: 0.77, green: 0.68, blue: 0.54)
    static let corner: CGFloat = 17
    static let serif = Font.system(.title, design: .serif)
}

struct PaperBackground: View {
    var body: some View {
        ZStack {
            Palette.background
            GeometryReader { proxy in
                Image("DarkPaper")
                    .resizable()
                    .scaledToFill()
                    .frame(width: proxy.size.width, height: proxy.size.height)
                    .clipped()
                    .opacity(0.055)
                    .blendMode(.softLight)
            }
        }
        .ignoresSafeArea()
    }
}

extension View {
    /// Editorial sections use space and a fine divider instead of a bordered card.
    func labCard(padding inset: CGFloat = 0) -> some View {
        self
            .padding(.horizontal, inset)
            .padding(.vertical, 18)
            .overlay(alignment: .bottom) {
                Rectangle().fill(Palette.line.opacity(0.52)).frame(height: 0.7)
            }
    }

    func sectionEyebrow() -> some View {
        font(.system(size: 11, weight: .semibold, design: .rounded))
            .tracking(1.15)
            .foregroundStyle(Palette.secondary)
    }
}

struct AppBrand: View {
    var compact = false
    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            (Text("PIZZA") + Text("LAB").foregroundColor(Palette.tomatoPale))
                .font(.system(size: 14, weight: .heavy, design: .rounded))
                .tracking(1.7)
            if !compact {
                Text("IMPASTO · A CASA")
                    .font(.system(size: 11, weight: .medium, design: .rounded))
                    .tracking(1.6)
                    .foregroundStyle(Palette.muted)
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
        VStack(alignment: .leading, spacing: 17) {
            HStack(spacing: 9) {
                Text(kicker.uppercased())
                    .font(.system(size: 11, weight: .semibold, design: .rounded))
                    .tracking(1.35)
                    .foregroundStyle(Palette.secondary)
                Capsule().fill(Palette.tomatoPale).frame(width: 24, height: 2)
            }

            HStack(alignment: .center, spacing: 4) {
                VStack(alignment: .leading, spacing: 10) {
                    Text(title)
                        .font(.system(size: 36, weight: .regular, design: .serif))
                        .tracking(-0.9)
                        .lineSpacing(-3)
                        .foregroundStyle(Palette.text)
                        .fixedSize(horizontal: false, vertical: true)
                    Text(subtitle)
                        .font(.system(size: 15, weight: .regular, design: .rounded))
                        .foregroundStyle(Palette.secondary)
                        .lineSpacing(3)
                        .fixedSize(horizontal: false, vertical: true)
                }
                if art {
                    Spacer(minLength: 0)
                    ZStack {
                        Circle().fill(Palette.tomato.opacity(0.20)).frame(width: 116, height: 116)
                        Circle().stroke(Palette.gold.opacity(0.22), style: StrokeStyle(lineWidth: 0.8, dash: [2, 5]))
                            .frame(width: 126, height: 126)
                        Image("PizzaWatercolor")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 132, height: 132)
                            .rotationEffect(.degrees(-7))
                            .accessibilityLabel("Ręcznie malowana akwarela pizzy")
                    }
                    .frame(width: 132, height: 132)
                } else {
                    ZStack {
                        Circle().fill(Palette.surface).frame(width: 68, height: 68)
                        Circle().stroke(Palette.gold.opacity(0.28), style: StrokeStyle(lineWidth: 0.8, dash: [2, 4]))
                            .frame(width: 77, height: 77)
                        Image(systemName: headerSymbol)
                            .font(.system(size: 31, weight: .light))
                            .foregroundStyle(Palette.tomatoPale.opacity(0.92))
                    }
                    .frame(width: 80, height: 80)
                }
            }
        }
        .padding(.top, 12)
        .padding(.bottom, 5)
    }

    private var headerSymbol: String {
        if kicker.contains("02") { return "chart.xyaxis.line" }
        if kicker.contains("03") { return "book.closed" }
        return "leaf"
    }
}

