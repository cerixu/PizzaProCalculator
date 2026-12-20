import SwiftUI

struct TimerAlarmSheet: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var store: DoughStore
    @State private var title = "Timer PizzaLab"
    @State private var minutes = 10
    @State private var seconds = 0
    @State private var busy = false
    @State private var message: String?

    var body: some View {
        NavigationStack {
            Form {
                Section("Nowy timer") {
                    TextField("Nazwa alarmu", text: $title)
                    Stepper("Minuty: \(minutes)", value: $minutes, in: 0...999)
                    Stepper("Sekundy: \(seconds)", value: $seconds, in: 0...59)
                    HStack {
                        Text("Łączny czas")
                        Spacer()
                        Text(totalDuration)
                            .foregroundStyle(.secondary)
                            .monospacedDigit()
                    }
                }
                Section {
                    Button {
                        Task { await createTimer() }
                    } label: {
                        HStack {
                            Spacer()
                            if busy { ProgressView() } else { Label("Uruchom timer i alarm", systemImage: "alarm") }
                            Spacer()
                        }
                    }
                    .disabled(busy || minutes * 60 + seconds < 1)
                } footer: {
                    Text("Timer ustawi lokalne powiadomienie oraz, jeśli dostępne i dozwolone, pełny alarm systemowy AlarmKit.")
                }
                if let message {
                    Section { Text(message).font(.footnote) }
                }
            }
            .navigationTitle("Alarm i timer")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Zamknij") { dismiss() } }
            }
            .task {
                _ = await PizzaLabNotifications.shared.requestPermissions()
                PizzaLabNotifications.shared.syncWithBatch(events: store.events, plan: store.plan, recipe: store.recipe)
            }
        }
    }

    private var totalDuration: String {
        String(format: "%02d:%02d", minutes, seconds)
    }

    private func createTimer() async {
        busy = true
        defer { busy = false }
        do {
            try await PizzaLabNotifications.shared.scheduleCustomTimer(title: title.isEmpty ? "Timer PizzaLab" : title, seconds: TimeInterval(minutes * 60 + seconds))
            message = "Timer został zaplanowany."
        } catch {
            message = "Nie udało się zaplanować alarmu: \(error.localizedDescription)"
        }
    }
}
