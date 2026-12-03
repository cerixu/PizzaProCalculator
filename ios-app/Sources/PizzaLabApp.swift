import SwiftUI

@main
struct PizzaLabApp: App {
    @StateObject private var store = DoughStore()

    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environmentObject(store)
                .preferredColorScheme(.dark)
                .tint(Palette.tomato)
        }
    }
}

