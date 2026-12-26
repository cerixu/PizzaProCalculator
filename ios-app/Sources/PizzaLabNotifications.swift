import ActivityKit
import Foundation
import UserNotifications
import SwiftUI
#if canImport(AlarmKit)
import AlarmKit
#endif

@MainActor
final class PizzaLabNotifications: ObservableObject {
    static let shared = PizzaLabNotifications()
    @Published private(set) var permissionGranted = false
    @Published private(set) var alarmKitAvailable = false
    @Published private(set) var activeActivity: Activity<PizzaLabActivityAttributes>?
    private let center = UNUserNotificationCenter.current()
    private let activityIDKey = "pizzalab.liveActivityID"
    private let systemAlarmIDKey = "pizzalab.stageAlarmID"

    private init() {
        refreshPermissions()
        restoreActivity()
    }

    func refreshPermissions() {
        center.getNotificationSettings { [weak self] settings in
            Task { @MainActor in
                self?.permissionGranted = settings.authorizationStatus == .authorized || settings.authorizationStatus == .provisional
            }
        }
        #if canImport(AlarmKit)
        if #available(iOS 26.1, *) {
            alarmKitAvailable = AlarmManager.shared.authorizationState == .authorized
        }
        #endif
    }

    func requestPermissions() async -> Bool {
        let localGranted = (try? await center.requestAuthorization(options: [.alert, .sound, .badge])) ?? false
        #if canImport(AlarmKit)
        if #available(iOS 26.1, *) {
            do {
                let state = try await AlarmManager.shared.requestAuthorization()
                alarmKitAvailable = state == .authorized
            } catch {
                alarmKitAvailable = false
            }
        }
        #endif
        permissionGranted = localGranted
        return localGranted
    }

    func syncWithBatch(events: [DoughEvent], plan: FermentationPlan, recipe: DoughRecipe) {
        guard let last = events.filter({ $0.stage != .measurement }).max(by: { $0.date < $1.date }) else {
            cancelStageReminder()
            endLiveActivity()
            return
        }
        if last.stage == .bake {
            cancelStageReminder()
            endLiveActivity()
            return
        }
        scheduleStageReminder(stage: last.stage, plan: plan, recipe: recipe, from: last.date)
    }

    func scheduleStageReminder(stage: DoughStage, plan: FermentationPlan, recipe: DoughRecipe, from date: Date = .now) {
        let duration: TimeInterval?
        let nextTitle: String
        switch stage {
        case .autolyse:
            duration = plan.autolyseMinutes * 60; nextTitle = "Koniec autolizy"
        case .mix:
            duration = plan.bulkMinutes * 60; nextTitle = "Koniec odpoczynku w dzieży"
        case .bulkEnd:
            duration = nil; nextTitle = "Przeniesienie ciasta na blat"
        case .benchEnd:
            duration = nil; nextTitle = "Kulkowanie"
        case .benchStart:
            duration = plan.benchMinutes * 60; nextTitle = "Koniec odpoczynku na blacie"
        case .ball:
            duration = nil; nextTitle = "Kulkowanie"
        case .ballRest:
            duration = plan.ballRoomHours * 3600; nextTitle = recipe.style.isPanStyle ? "Sprawdź ciasto w kuwecie" : "Sprawdź kulki"
        case .fridge:
            duration = plan.fridgeHours * 3600; nextTitle = "Wyjmij ciasto z lodówki"
        case .takeout:
            duration = plan.finalHours * 3600; nextTitle = "Czas na wypiek"
        default:
            duration = nil; nextTitle = stage.short(for: recipe.style)
        }
        // The end of bench rest is the beginning of the hands-on balling task.
        // Show its animated activity without inventing a countdown.
        if stage == .benchEnd {
            cancelStageReminder()
            startOrUpdateLiveActivity(stage: stage, deadline: nil, recipe: recipe, duration: nil)
            return
        }
        // Balling has been completed and the dough moves to its resting stage.
        if stage == .ball {
            cancelStageReminder()
            endLiveActivity()
            return
        }
        guard let duration, duration > 0 else {
            cancelStageReminder()
            endLiveActivity()
            return
        }
        let deadline = date.addingTimeInterval(duration)
        // Do not recreate an already-expired reminder every time a measurement is saved
        // or the process screen is reopened. The delivered alert is the single reminder.
        guard deadline > .now else {
            cancelStageReminder()
            endLiveActivity()
            return
        }
        scheduleLocalNotification(title: nextTitle, body: "PizzaLab · \(recipe.name). Zaplanowany etap właśnie nadszedł.", at: deadline, identifier: "pizzalab.next-stage")
        // Keep Live Activity focused on the dough work and short counter stages.
        // Ball rest, fridge fermentation and baking use notifications/alarms only.
        switch stage {
        case .autolyse, .mix, .benchStart:
            startOrUpdateLiveActivity(stage: stage, deadline: deadline, recipe: recipe, duration: duration)
        default:
            endLiveActivity()
        }
        #if canImport(AlarmKit)
        if #available(iOS 26.1, *), alarmKitAvailable {
            Task { await scheduleSystemAlarm(title: nextTitle, at: deadline) }
        }
        #endif
    }

    func scheduleCustomTimer(title: String, seconds: TimeInterval) async throws {
        let deadline = Date.now.addingTimeInterval(max(1, seconds))
        scheduleLocalNotification(title: title, body: "Twój timer PizzaLab dobiegł końca.", at: deadline, identifier: "pizzalab.custom.\(UUID().uuidString)")
        #if canImport(AlarmKit)
        if #available(iOS 26.1, *), alarmKitAvailable {
            try await scheduleSystemAlarm(title: title, at: deadline)
        }
        #endif
    }

    private func scheduleLocalNotification(title: String, body: String, at date: Date, identifier: String) {
        center.removePendingNotificationRequests(withIdentifiers: [identifier])
        let content = UNMutableNotificationContent()
        content.title = title
        content.body = body
        content.sound = .default
        content.categoryIdentifier = "PIZZALAB_STAGE"
        let interval = max(1, date.timeIntervalSinceNow)
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: interval, repeats: false)
        center.add(UNNotificationRequest(identifier: identifier, content: content, trigger: trigger))
    }

    func cancelStageReminder() {
        center.removePendingNotificationRequests(withIdentifiers: ["pizzalab.next-stage"])
        #if canImport(AlarmKit)
        if #available(iOS 26.1, *),
           let rawID = UserDefaults.standard.string(forKey: systemAlarmIDKey),
           let id = UUID(uuidString: rawID) {
            Task {
                try? await AlarmManager.shared.cancel(id: id)
                UserDefaults.standard.removeObject(forKey: systemAlarmIDKey)
            }
        }
        #endif
    }

    private func restoreActivity() {
        guard let id = UserDefaults.standard.string(forKey: activityIDKey) else { return }
        activeActivity = Activity<PizzaLabActivityAttributes>.activities.first { $0.id == id }
    }

    private func startOrUpdateLiveActivity(stage: DoughStage, deadline: Date?, recipe: DoughRecipe, duration: TimeInterval?) {
        guard ActivityAuthorizationInfo().areActivitiesEnabled else { return }

        let showsTimer = deadline != nil && (duration ?? 0) > 0
        let endDate = deadline ?? .now
        let startDate = showsTimer ? endDate.addingTimeInterval(-(duration ?? 0)) : .now

        let title: String
        let detail: String
        switch stage {
        case .autolyse:
            title = "Autoliza"
            detail = "Mąka i woda · spokojny odpoczynek"
        case .mix:
            title = "Ciasto w dzieży"
            detail = "Po mieszaniu · odpoczynek przed blatem"
        case .benchStart:
            title = "Odpoczynek na blacie"
            detail = "Ciasto rozluźnia się przed dzieleniem"
        case .benchEnd:
            title = "Kulkowanie"
            detail = recipe.style.isPanStyle
                ? "Formowanie ciasta do kuwety lub blachy"
                : "\(recipe.count) porcji · \(Int(recipe.ballWeight.rounded())) g każda"
        default:
            title = stage.short(for: recipe.style)
            detail = recipe.name
        }

        let state = PizzaLabActivityAttributes.ContentState(
            stageID: stage.rawValue,
            showsTimer: showsTimer,
            stageTitle: title,
            stageDetail: detail,
            startDate: startDate,
            endDate: endDate,
            progress: 0,
            batchName: recipe.name
        )
        let staleDate = showsTimer ? endDate.addingTimeInterval(3600) : Date.now.addingTimeInterval(1800)
        let content = ActivityContent(state: state, staleDate: staleDate)
        if let activity = activeActivity {
            Task { await activity.update(content) }
            return
        }
        do {
            let attributes = PizzaLabActivityAttributes(batchID: UUID().uuidString)
            let activity = try Activity.request(attributes: attributes, content: content, pushType: nil)
            activeActivity = activity
            UserDefaults.standard.set(activity.id, forKey: activityIDKey)
        } catch {
            print("PizzaLab Live Activity failed: \\(error.localizedDescription)")
        }
    }

    func endLiveActivity() {
        guard let activity = activeActivity else { return }
        Task {
            await activity.end(nil, dismissalPolicy: .immediate)
            await MainActor.run {
                self.activeActivity = nil
                UserDefaults.standard.removeObject(forKey: self.activityIDKey)
            }
        }
    }

    #if canImport(AlarmKit)
    @available(iOS 26.1, *)
    private func scheduleSystemAlarm(title: String, at date: Date) async {
        struct EmptyMetadata: AlarmMetadata {}
        let alert = AlarmPresentation.Alert(
            title: LocalizedStringResource(stringLiteral: title)
        )
        let presentation = AlarmPresentation(alert: alert)
        let attributes = AlarmAttributes<EmptyMetadata>(
            presentation: presentation,
            metadata: EmptyMetadata(),
            tintColor: .orange
        )
        let id = UUID()
        if let oldID = UserDefaults.standard.string(forKey: systemAlarmIDKey),
           let oldUUID = UUID(uuidString: oldID) {
            try? await AlarmManager.shared.cancel(id: oldUUID)
        }
        typealias Configuration = AlarmManager.AlarmConfiguration<EmptyMetadata>
        let configuration = Configuration.alarm(
            schedule: .fixed(date),
            attributes: attributes,
            sound: .default
        )
        do {
            _ = try await AlarmManager.shared.schedule(id: id, configuration: configuration)
            UserDefaults.standard.set(id.uuidString, forKey: systemAlarmIDKey)
        } catch {
            print("PizzaLab AlarmKit scheduling failed: \(error.localizedDescription)")
        }
    }
    #endif
}
