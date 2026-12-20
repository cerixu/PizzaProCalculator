import ActivityKit
import Foundation

struct PizzaLabActivityAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        var stageTitle: String
        var stageDetail: String
        var endDate: Date
        var progress: Double
        var batchName: String
    }
    var batchID: String
}
