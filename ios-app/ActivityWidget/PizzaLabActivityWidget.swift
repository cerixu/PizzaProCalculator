import ActivityKit
import SwiftUI
import WidgetKit

@main
struct PizzaLabActivityWidget: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: PizzaLabActivityAttributes.self) { context in
            let stage = context.state.stageID ?? "mix"
            let showsTimer = context.state.showsTimer ?? true

            HStack(spacing: 14) {
                StageArtwork(stage: stage)
                    .frame(width: 86, height: 82)

                VStack(alignment: .leading, spacing: 6) {
                    HStack(spacing: 5) {
                        Circle()
                            .fill(Color.orange)
                            .frame(width: 5, height: 5)
                        Text("PIZZALAB  /  PROCESS")
                            .font(.system(size: 9, weight: .bold, design: .rounded))
                            .tracking(1.25)
                            .foregroundStyle(.white.opacity(0.58))
                        Spacer(minLength: 2)
                        Text(context.state.batchName.uppercased())
                            .font(.system(size: 8, weight: .semibold, design: .rounded))
                            .tracking(0.6)
                            .foregroundStyle(.white.opacity(0.42))
                            .lineLimit(1)
                    }

                    Text(context.state.stageTitle)
                        .font(.system(size: 17, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                        .lineLimit(1)
                        .minimumScaleFactor(0.82)

                    Text(context.state.stageDetail)
                        .font(.system(size: 10, weight: .medium, design: .rounded))
                        .foregroundStyle(.white.opacity(0.58))
                        .lineLimit(1)

                    if showsTimer {
                        Text(context.state.endDate, style: .timer)
                            .font(.system(size: 23, weight: .bold, design: .rounded).monospacedDigit())
                            .foregroundStyle(Color(red: 1.0, green: 0.66, blue: 0.34))
                            .contentTransition(.numericText())
                    } else {
                        Text("FORMUJEMY CIASTO")
                            .font(.system(size: 10, weight: .heavy, design: .rounded))
                            .tracking(1.35)
                            .foregroundStyle(Color(red: 1.0, green: 0.66, blue: 0.34))
                    }
                }
                Spacer(minLength: 0)
            }
            .padding(.horizontal, 15)
            .padding(.vertical, 13)
            .activityBackgroundTint(Color(red: 0.075, green: 0.078, blue: 0.082))
            .activitySystemActionForegroundColor(.white)
        } dynamicIsland: { context in
            let stage = context.state.stageID ?? "mix"
            let showsTimer = context.state.showsTimer ?? true

            DynamicIsland {
                DynamicIslandExpandedRegion(.leading) {
                    StageArtwork(stage: stage)
                        .frame(width: 54, height: 50)
                }
                DynamicIslandExpandedRegion(.trailing) {
                    if showsTimer {
                        Text(context.state.endDate, style: .timer)
                            .font(.system(size: 15, weight: .bold, design: .rounded).monospacedDigit())
                            .foregroundStyle(Color.orange)
                    } else {
                        Image(systemName: "hand.raised.fingers.spread.fill")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundStyle(Color.orange)
                    }
                }
                DynamicIslandExpandedRegion(.center) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(context.state.stageTitle)
                            .font(.system(size: 12, weight: .bold, design: .rounded))
                            .lineLimit(1)
                        Text(context.state.batchName)
                            .font(.system(size: 9, weight: .medium, design: .rounded))
                            .foregroundStyle(.secondary)
                            .lineLimit(1)
                    }
                }
                DynamicIslandExpandedRegion(.bottom) {
                    HStack(spacing: 7) {
                        Capsule()
                            .fill(Color.orange)
                            .frame(width: 18, height: 3)
                        Text(context.state.stageDetail)
                            .font(.system(size: 10, weight: .medium, design: .rounded))
                            .foregroundStyle(.secondary)
                            .lineLimit(1)
                        Spacer(minLength: 4)
                        if showsTimer {
                            Text(context.state.endDate, style: .timer)
                                .font(.system(size: 11, weight: .bold, design: .rounded).monospacedDigit())
                                .foregroundStyle(.orange)
                        } else {
                            Text("KULKOWANIE")
                                .font(.system(size: 9, weight: .heavy, design: .rounded))
                                .tracking(0.7)
                                .foregroundStyle(.orange)
                        }
                    }
                }
            } compactLeading: {
                StageGlyph(stage: stage)
                    .foregroundStyle(Color.orange)
            } compactTrailing: {
                if showsTimer {
                    Text(context.state.endDate, style: .timer)
                        .font(.system(size: 11, weight: .bold, design: .rounded).monospacedDigit())
                        .foregroundStyle(.white)
                } else {
                    Image(systemName: "hand.raised.fingers.spread.fill")
                        .foregroundStyle(Color.orange)
                }
            } minimal: {
                StageGlyph(stage: stage)
                    .foregroundStyle(Color.orange)
            }
            .keylineTint(Color.orange)
        }
    }
}

// MARK: - Animated dough illustrations

private struct StageArtwork: View {
    let stage: String
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        ZStack {
            Circle()
                .fill(
                    RadialGradient(
                        colors: [Color.orange.opacity(0.20), Color.orange.opacity(0.035), .clear],
                        center: .center,
                        startRadius: 2,
                        endRadius: 49
                    )
                )
            Circle()
                .stroke(Color.white.opacity(0.09), lineWidth: 1)
                .padding(4)

            TimelineView(.animation(minimumInterval: 1.0 / 12.0, paused: reduceMotion)) { timeline in
                let t = timeline.date.timeIntervalSinceReferenceDate
                switch stage {
                case "benchEnd", "ball":
                    BallingArtwork(phase: t)
                case "benchStart":
                    RestingDoughArtwork(phase: t)
                case "autolyse":
                    AutolyseArtwork(phase: t)
                default:
                    MixingBowlArtwork(phase: t)
                }
            }
            .padding(8)
        }
        .accessibilityLabel(accessibilityDescription)
    }

    private var accessibilityDescription: String {
        switch stage {
        case "benchEnd", "ball": "Animacja formowania kulek z ciasta"
        case "benchStart": "Animacja odpoczywającego ciasta"
        case "autolyse": "Animacja łączenia mąki z wodą"
        default: "Animacja ciasta obracającego się w dzieży"
        }
    }
}

private struct MixingBowlArtwork: View {
    let phase: TimeInterval

    var body: some View {
        ZStack {
            Ellipse()
                .fill(Color.black.opacity(0.24))
                .frame(width: 58, height: 13)
                .offset(y: 23)

            BowlShape()
                .fill(
                    LinearGradient(
                        colors: [Color.white.opacity(0.28), Color.white.opacity(0.075), Color.white.opacity(0.16)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .overlay(BowlShape().stroke(Color.white.opacity(0.46), lineWidth: 1.2))
                .frame(width: 58, height: 47)
                .offset(y: 12)

            Ellipse()
                .fill(Color(red: 0.68, green: 0.36, blue: 0.18))
                .frame(width: 44, height: 17)
                .overlay(
                    Ellipse().stroke(Color(red: 1.0, green: 0.72, blue: 0.43).opacity(0.8), lineWidth: 1)
                )
                .rotationEffect(.degrees(sin(phase * 2.2) * 9))
                .offset(y: -5 + sin(phase * 2.2) * 1.5)

            Ellipse()
                .trim(from: 0.08, to: 0.77)
                .stroke(Color(red: 1.0, green: 0.78, blue: 0.53), style: StrokeStyle(lineWidth: 2.8, lineCap: .round))
                .frame(width: 25, height: 8)
                .rotationEffect(.degrees(phase * 105))
                .offset(y: -5)

            Capsule()
                .fill(Color.white.opacity(0.8))
                .frame(width: 3.2, height: 29)
                .rotationEffect(.degrees(13 + sin(phase * 2.2) * 16), anchor: .top)
                .offset(x: 2, y: -25)

            Circle()
                .fill(Color.orange)
                .frame(width: 4, height: 4)
                .offset(x: -23, y: -13)
        }
    }
}

private struct BallingArtwork: View {
    let phase: TimeInterval

    var body: some View {
        ZStack {
            Ellipse()
                .fill(Color.black.opacity(0.22))
                .frame(width: 57, height: 12)
                .offset(y: 22)

            Circle()
                .fill(
                    RadialGradient(
                        colors: [Color(red: 1.0, green: 0.79, blue: 0.54), Color(red: 0.78, green: 0.43, blue: 0.22), Color(red: 0.52, green: 0.25, blue: 0.13)],
                        center: .topLeading,
                        startRadius: 1,
                        endRadius: 39
                    )
                )
                .frame(width: 34, height: 34)
                .overlay(
                    Circle().stroke(Color(red: 1.0, green: 0.78, blue: 0.52).opacity(0.75), lineWidth: 1)
                )
                .overlay(
                    Ellipse()
                        .stroke(Color.white.opacity(0.32), lineWidth: 1.3)
                        .frame(width: 12, height: 6)
                        .offset(x: -7, y: -10)
                )
                .rotationEffect(.degrees(phase * 22))
                .offset(y: 5 + abs(sin(phase * 2.0)) * 1.4)
                .shadow(color: Color.orange.opacity(0.25), radius: 5, y: 3)

            PalmStroke()
                .stroke(Color(red: 1.0, green: 0.77, blue: 0.57), style: StrokeStyle(lineWidth: 4.5, lineCap: .round, lineJoin: .round))
                .frame(width: 27, height: 26)
                .rotationEffect(.degrees(-18 + sin(phase * 2.0) * 7))
                .offset(x: -19, y: 6)

            PalmStroke()
                .stroke(Color(red: 1.0, green: 0.77, blue: 0.57), style: StrokeStyle(lineWidth: 4.5, lineCap: .round, lineJoin: .round))
                .frame(width: 27, height: 26)
                .scaleEffect(x: -1, y: 1)
                .rotationEffect(.degrees(18 - sin(phase * 2.0) * 7))
                .offset(x: 19, y: 6)

            Circle()
                .fill(Color.white.opacity(0.72))
                .frame(width: 3, height: 3)
                .offset(x: -26, y: -22)
        }
    }
}

private struct PalmStroke: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.minX + 2, y: rect.maxY - 2))
        path.addQuadCurve(
            to: CGPoint(x: rect.maxX - 2, y: rect.minY + 4),
            control: CGPoint(x: rect.minX + 7, y: rect.minY - 4)
        )
        return path
    }
}

private struct RestingDoughArtwork: View {
    let phase: TimeInterval

    var body: some View {
        ZStack {
            ForEach(0..<2, id: \.self) { index in
                Circle()
                    .stroke(Color.orange.opacity(0.18 - Double(index) * 0.05), lineWidth: 1)
                    .frame(width: CGFloat(43 + index * 13), height: CGFloat(43 + index * 13))
                    .scaleEffect(0.95 + 0.05 * sin(phase * 1.35 - Double(index) * 0.65))
            }
            Ellipse()
                .fill(Color(red: 0.83, green: 0.55, blue: 0.32))
                .frame(width: 43, height: 27)
                .overlay(Ellipse().stroke(Color.orange.opacity(0.65), lineWidth: 1))
                .scaleEffect(x: 1 + 0.025 * sin(phase), y: 1 + 0.06 * sin(phase))
                .offset(y: 7)
            Circle()
                .fill(Color.white.opacity(0.38))
                .frame(width: 4, height: 4)
                .offset(x: -9, y: 1)
        }
    }
}

private struct AutolyseArtwork: View {
    let phase: TimeInterval

    var body: some View {
        ZStack {
            Ellipse()
                .fill(Color.white.opacity(0.10))
                .frame(width: 52, height: 17)
                .offset(y: 15)
            Ellipse()
                .stroke(Color.white.opacity(0.52), lineWidth: 1.6)
                .frame(width: 52, height: 17)
                .offset(y: 15)
            Ellipse()
                .fill(Color(red: 0.78, green: 0.57, blue: 0.39))
                .frame(width: 43, height: 12)
                .offset(y: 13)
            ForEach(0..<4, id: \.self) { index in
                Circle()
                    .fill(Color(red: 1.0, green: 0.83, blue: 0.61).opacity(0.8))
                    .frame(width: 3, height: 3)
                    .offset(
                        x: cos(phase * 0.8 + Double(index) * 1.57) * 15,
                        y: sin(phase * 0.8 + Double(index) * 1.57) * 7
                    )
            }
        }
    }
}

private struct BowlShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.minX + 2, y: rect.minY + 3))
        path.addQuadCurve(
            to: CGPoint(x: rect.maxX - 2, y: rect.minY + 3),
            control: CGPoint(x: rect.midX, y: rect.minY + 13)
        )
        path.addQuadCurve(
            to: CGPoint(x: rect.midX, y: rect.maxY - 1),
            control: CGPoint(x: rect.maxX - 7, y: rect.maxY - 1)
        )
        path.addQuadCurve(
            to: CGPoint(x: rect.minX + 2, y: rect.minY + 3),
            control: CGPoint(x: rect.minX + 7, y: rect.maxY - 1)
        )
        path.closeSubpath()
        return path
    }
}

private struct StageGlyph: View {
    let stage: String

    var body: some View {
        Group {
            switch stage {
            case "benchEnd", "ball":
                Image(systemName: "hands.sparkles")
            case "benchStart":
                Image(systemName: "circle.dotted")
            case "autolyse":
                Image(systemName: "drop.circle")
            default:
                Image(systemName: "arrow.triangle.2.circlepath")
            }
        }
        .font(.system(size: 15, weight: .semibold))
    }
}
