import SwiftUI

enum Palette {
    // Warm charcoal, like a darkened kitchen table, with a quiet paper palette.
    static let background = Color(red: 0.075, green: 0.078, blue: 0.071)
    static let surface = Color(red: 0.125, green: 0.127, blue: 0.113)
    static let raised = Color(red: 0.172, green: 0.169, blue: 0.148)
    static let line = Color(red: 0.26, green: 0.25, blue: 0.22)
    static let text = Color(red: 0.94, green: 0.90, blue: 0.81)
    static let secondary = Color(red: 0.72, green: 0.69, blue: 0.61)
    static let muted = Color(red: 0.53, green: 0.51, blue: 0.45)
    static let tomato = Color(red: 0.58, green: 0.30, blue: 0.24)
    static let tomatoPale = Color(red: 0.87, green: 0.55, blue: 0.40)
    static let dough = Color(red: 0.87, green: 0.77, blue: 0.60)
    static let basil = Color(red: 0.55, green: 0.63, blue: 0.46)
    static let chalkBlue = Color(red: 0.56, green: 0.68, blue: 0.68)
    static let graphite = Color(red: 0.19, green: 0.19, blue: 0.17)
    static let gold = Color(red: 0.76, green: 0.62, blue: 0.40)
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
                    .opacity(0.13)
                    .blendMode(.screen)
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
            .padding(.vertical, 16)
            .overlay(alignment: .bottom) {
                Rectangle().fill(Palette.line.opacity(0.35)).frame(height: 0.6)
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
            Text(kicker.uppercased())
                .font(.system(size: 11, weight: .semibold, design: .rounded))
                .tracking(1.35)
                .foregroundStyle(Palette.gold)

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
                    Image("PizzaWatercolor")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 128, height: 128)
                        .rotationEffect(.degrees(-7))
                        .accessibilityLabel("Ręcznie malowana akwarela pizzy")
                }
            }
        }
        .padding(.top, 16)
        .padding(.bottom, 8)
    }
}

