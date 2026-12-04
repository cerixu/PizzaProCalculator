import SwiftUI

enum AppTab: Hashable {
    case dough, process, learn, flour
}

struct MainTabView: View {
    @EnvironmentObject private var store: DoughStore
    @Environment(\.scenePhase) private var scenePhase
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var selected: AppTab = .dough
    @State private var showingSettings = false

    var body: some View {
        ZStack {
            RecipeView()
                .opacity(selected == .dough ? 1 : 0)
                .scaleEffect(selected == .dough ? 1 : 0.988)
                .allowsHitTesting(selected == .dough)
                .accessibilityHidden(selected != .dough)
            ProcessView()
                .opacity(selected == .process ? 1 : 0)
                .scaleEffect(selected == .process ? 1 : 0.988)
                .allowsHitTesting(selected == .process)
                .accessibilityHidden(selected != .process)
            KnowledgeView()
                .opacity(selected == .learn ? 1 : 0)
                .scaleEffect(selected == .learn ? 1 : 0.988)
                .allowsHitTesting(selected == .learn)
                .accessibilityHidden(selected != .learn)
            FlourAtlasView()
                .opacity(selected == .flour ? 1 : 0)
                .scaleEffect(selected == .flour ? 1 : 0.988)
                .allowsHitTesting(selected == .flour)
                .accessibilityHidden(selected != .flour)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .animation(reduceMotion ? nil : .easeInOut(duration: 0.24), value: selected)
        .safeAreaInset(edge: .bottom, spacing: 0) {
            customTabBar
        }
        .tint(Palette.berry)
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

    private var customTabBar: some View {
        HStack(spacing: 4) {
            tabButton(.dough, title: "Ciasto")
            tabButton(.process, title: "Fermentacja")
            tabButton(.learn, title: "Nauka")
            tabButton(.flour, title: "Mąki")
        }
        .padding(6)
        .background(Palette.surface, in: Capsule())
        .overlay(Capsule().stroke(Palette.line.opacity(0.8), lineWidth: 0.8))
        .shadow(color: .black.opacity(0.34), radius: 20, y: 7)
        .padding(.horizontal, 15)
        .padding(.top, 8)
        .padding(.bottom, 4)
        .background {
            LinearGradient(colors: [Palette.background.opacity(0), Palette.background.opacity(0.96)], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea(edges: .bottom)
        }
    }

    private func tabButton(_ tab: AppTab, title: String) -> some View {
        let isSelected = selected == tab
        return Button {
            if reduceMotion { selected = tab }
            else { withAnimation(.spring(response: 0.32, dampingFraction: 0.78)) { selected = tab } }
        } label: {
            VStack(spacing: 4) {
                StudioTabGlyph(kind: illustrationKind(for: tab), selected: isSelected)
                Text(title)
                    .font(.system(size: 10, weight: isSelected ? .bold : .medium, design: .rounded))
                    .lineLimit(1)
                    .minimumScaleFactor(0.78)
            }
            .foregroundStyle(isSelected ? Palette.text : Palette.secondary)
            .frame(maxWidth: .infinity, minHeight: 50)
            .background {
                if isSelected {
                    RoundedRectangle(cornerRadius: 19, style: .continuous)
                        .fill(Palette.tomato.opacity(0.48))
                }
            }
            .contentShape(RoundedRectangle(cornerRadius: 19, style: .continuous))
        }
        .buttonStyle(TactileButtonStyle())
        .accessibilityLabel(title)
        .accessibilityIdentifier("main-tab-\(title)")
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    private func illustrationKind(for tab: AppTab) -> StudioIllustrationKind {
        switch tab {
        case .dough: .pizza
        case .process: .fermentation
        case .learn: .book
        case .flour: .wheat
        }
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
                        .foregroundStyle(Palette.dough)
                        .frame(width: 40, height: 40)
                        .background(Palette.surface, in: Circle())
                        .contentShape(Rectangle())
                }
                .accessibilityLabel("Menu aplikacji")
            }
            .padding(.horizontal, 20)
            .padding(.top, 5)
            .padding(.bottom, 2)

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 19) {
                    ScreenHeader(kicker: section, title: title, subtitle: subtitle, art: art)
                    content
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 30)
                .frame(maxWidth: 680, alignment: .leading)
                .frame(maxWidth: .infinity)
            }
            .scrollDismissesKeyboard(.interactively)
            .background(PaperBackground())
        }
        .background(PaperBackground())
        .sheet(isPresented: $showingSettings) {
            SettingsView().environmentObject(store)
        }
    }
}

