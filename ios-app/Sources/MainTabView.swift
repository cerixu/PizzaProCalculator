import SwiftUI

enum AppTab: Hashable {
    case dough, process, learn, flour
}

struct MainTabView: View {
    @EnvironmentObject private var store: DoughStore
    @Environment(\.scenePhase) private var scenePhase
    @State private var selected: AppTab = .dough
    @State private var showingSettings = false

    var body: some View {
        TabView(selection: $selected) {
            RecipeView()
                .tabItem { Text("Ciasto") }
                .tag(AppTab.dough)
            ProcessView()
                .tabItem { Text("Fermentacja") }
                .tag(AppTab.process)
            KnowledgeView()
                .tabItem { Text("Nauka") }
                .tag(AppTab.learn)
            FlourAtlasView()
                .tabItem { Text("Mąki") }
                .tag(AppTab.flour)
        }
        .toolbarBackground(Palette.surface, for: .tabBar)
        .toolbarBackground(.visible, for: .tabBar)
        .tint(Palette.tomatoPale)
        .onChange(of: scenePhase) { _, phase in
            if phase == .inactive || phase == .background { store.saveImmediately() }
        }
        .sheet(isPresented: $showingSettings) {
            SettingsView()
                .environmentObject(store)
        }
        .environment(\.openURL, OpenURLAction { url in
            if url.scheme == "pizzalab" {
                selected = url.host == "process" ? .process : .dough
                return .handled
            }
            return .systemAction
        })
    }
}

struct ScreenShell<Content: View>: View {
    var section: String
    var title: String
    var subtitle: String
    var art = false
    let content: Content
    @State private var showingSettings = false
    @EnvironmentObject private var store: DoughStore

    init(section: String, title: String, subtitle: String, art: Bool = false, @ViewBuilder content: () -> Content) {
        self.section = section
        self.title = title
        self.subtitle = subtitle
        self.art = art
        self.content = content()
    }

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                AppBrand()
                Spacer()
                Menu {
                    Button("Kopia i eksport danych", systemImage: "externaldrive") { showingSettings = true }
                    Button("O aplikacji", systemImage: "info.circle") { showingSettings = true }
                } label: {
                    Image(systemName: "ellipsis")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundStyle(Palette.secondary)
                        .frame(width: 34, height: 34)
                }
                .accessibilityLabel("Menu aplikacji")
            }
            .padding(.horizontal, 20)
            .padding(.top, 7)
            .padding(.bottom, 5)
            .background(PaperBackground())

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 17) {
                    ScreenHeader(kicker: section, title: title, subtitle: subtitle, art: art)
                    content
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 30)
                .frame(maxWidth: 680, alignment: .leading)
                .frame(maxWidth: .infinity)
            }
            .background(PaperBackground())
        }
        .background(PaperBackground())
        .sheet(isPresented: $showingSettings) {
            SettingsView().environmentObject(store)
        }
    }
}

