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
                .tabItem { TabGlyph(kind: .dough); Text("Ciasto") }
                .tag(AppTab.dough)
            ProcessView()
                .tabItem { TabGlyph(kind: .fermentation); Text("Fermentacja") }
                .tag(AppTab.process)
            KnowledgeView()
                .tabItem { TabGlyph(kind: .knowledge); Text("Nauka") }
                .tag(AppTab.learn)
            FlourAtlasView()
                .tabItem { TabGlyph(kind: .flour); Text("Mąki") }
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
                Spacer()
                Menu {
                    Button("Kopia i eksport danych", systemImage: "externaldrive") { showingSettings = true }
                    Button("O aplikacji", systemImage: "info.circle") { showingSettings = true }
                } label: {
                    Image(systemName: "ellipsis")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundStyle(Palette.secondary)
                        .frame(width: 38, height: 32)
                        .contentShape(Rectangle())
                }
                .accessibilityLabel("Menu aplikacji")
            }
            .padding(.horizontal, 20)
            .padding(.top, 3)
            .padding(.bottom, 1)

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

