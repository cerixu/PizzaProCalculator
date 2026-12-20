import ActivityKit
import SwiftUI
import WidgetKit
import Foundation

struct PizzaLabActivityAttributes: ActivityAttributes {
    struct ContentState: Codable, Hashable {
        var stageTitle: String
        var stageDetail: String
        var startDate: Date
        var endDate: Date
        var progress: Double
        var batchName: String
    }
    var batchID: String
}

@main
struct PizzaLabWidgetBundle: WidgetBundle {
    var body: some Widget {
        PizzaLabLiveActivityWidget()
    }
}

struct PizzaLabLiveActivityWidget: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: PizzaLabActivityAttributes.self) { context in
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Label("PIZZALAB", systemImage: "flame.fill")
                        .font(.system(size: 10, weight: .bold, design: .rounded))
                        .tracking(1.2)
                        .foregroundStyle(.orange)
                    Spacer()
                    Text(context.state.batchName).font(.caption).foregroundStyle(.secondary).lineLimit(1)
                }
                Text(context.state.stageTitle)
                    .font(.system(size: 17, weight: .semibold, design: .rounded))
                HStack {
                    Text("Kolejny etap")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Spacer()
                    Text(timerInterval: Date.now...context.state.endDate, countsDown: true)
                        .font(.system(.title3, design: .rounded, weight: .bold))
                        .monospacedDigit()
                        .foregroundStyle(.orange)
                }
                ProgressView(timerInterval: context.state.startDate...context.state.endDate, countsDown: false)
                    .tint(.orange)
            }
            .padding(16)
            .activityBackgroundTint(Color.black.opacity(0.92))
            .activitySystemActionForegroundColor(.white)
        } dynamicIsland: { context in
            DynamicIsland {
                DynamicIslandExpandedRegion(.leading) {
                    Image(systemName: "flame.fill").foregroundStyle(.orange)
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text(timerInterval: Date.now...context.state.endDate, countsDown: true)
                        .font(.system(.title3, design: .rounded, weight: .bold))
                        .monospacedDigit()
                }
                DynamicIslandExpandedRegion(.center) {
                    Text(context.state.stageTitle).font(.headline).lineLimit(1)
                }
                DynamicIslandExpandedRegion(.bottom) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text(context.state.batchName).font(.caption).foregroundStyle(.secondary)
                        ProgressView(timerInterval: context.state.startDate...context.state.endDate, countsDown: false).tint(.orange)
                        Text(context.state.stageDetail).font(.caption2).foregroundStyle(.secondary)
                    }
                }
            } compactLeading: {
                Image(systemName: "flame.fill").foregroundStyle(.orange)
            } compactTrailing: {
                Text(timerInterval: Date.now...context.state.endDate, countsDown: true)
                    .font(.system(size: 12, weight: .bold, design: .rounded))
                    .monospacedDigit()
            } minimal: {
                Image(systemName: "flame.fill").foregroundStyle(.orange)
            }
            .keylineTint(.orange)
            .widgetURL(URL(string: "pizzalab://process"))
        }
    }
}
