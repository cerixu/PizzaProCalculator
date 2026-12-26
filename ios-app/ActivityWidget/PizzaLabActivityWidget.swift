import ActivityKit
import SwiftUI
import WidgetKit

@main
struct PizzaLabActivityWidget: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: PizzaLabActivityAttributes.self) { context in
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Label("PIZZALAB", systemImage: "timer")
                        .font(.system(size: 10, weight: .bold, design: .rounded))
                        .tracking(1)
                    Spacer()
                    Text(context.state.batchName)
                        .font(.system(size: 10, weight: .medium, design: .rounded))
                        .lineLimit(1)
                }
                .foregroundStyle(.secondary)
                HStack(alignment: .center) {
                    VStack(alignment: .leading, spacing: 3) {
                        Text(context.state.stageTitle)
                            .font(.system(size: 16, weight: .semibold, design: .rounded))
                        Text(context.state.stageDetail)
                            .font(.system(size: 11, design: .rounded))
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                    Text(context.state.endDate, style: .timer)
                        .font(.system(size: 21, weight: .bold, design: .rounded).monospacedDigit())
                        .foregroundStyle(.orange)
                        .multilineTextAlignment(.trailing)
                }
            }
            .padding()
            .activityBackgroundTint(Color.black.opacity(0.88))
            .activitySystemActionForegroundColor(.white)
        } dynamicIsland: { context in
            DynamicIsland {
                DynamicIslandExpandedRegion(.leading) {
                    Image(systemName: "timer")
                        .font(.title2)
                        .foregroundStyle(.orange)
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text(context.state.endDate, style: .timer)
                        .font(.system(size: 16, weight: .bold, design: .rounded).monospacedDigit())
                        .foregroundStyle(.orange)
                }
                DynamicIslandExpandedRegion(.center) {
                    Text(context.state.stageTitle)
                        .font(.system(size: 13, weight: .semibold, design: .rounded))
                        .lineLimit(1)
                }
                DynamicIslandExpandedRegion(.bottom) {
                    HStack {
                        Text(context.state.batchName)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        Spacer()
                        Text("Następny etap")
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                    }
                }
            } compactLeading: {
                Image(systemName: "timer")
                    .foregroundStyle(.orange)
            } compactTrailing: {
                Text(context.state.endDate, style: .timer)
                    .font(.system(size: 12, weight: .bold, design: .rounded).monospacedDigit())
            } minimal: {
                Image(systemName: "timer")
                    .foregroundStyle(.orange)
            }
            .keylineTint(.orange)
        }
    }
}
