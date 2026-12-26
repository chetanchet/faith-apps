import SwiftUI
import FaithCore

struct NoorRootView: View {
    @ObservedObject var session: FaithObservableSession

    var body: some View {
        TabView {
            NoorTodayView(session: session)
                .tabItem { Label(session.ui.tabSalah, systemImage: "moon.stars.fill") }
            NoorTasbihView(session: session)
                .tabItem { Label(session.ui.tabTasbih, systemImage: "circle.grid.3x3.fill") }
            NoorLibraryView(session: session)
                .tabItem { Label(session.copy.libraryTitle, systemImage: session.brand.iconography.librarySymbol) }
            NoorInsightsView(session: session)
                .tabItem { Label(session.copy.insightsTitle, systemImage: session.brand.iconography.insightsSymbol) }
            FaithSettingsView(session: session)
                .tabItem { Label(session.copy.settingsTitle, systemImage: session.brand.iconography.settingsSymbol) }
        }
        .tint(session.brand.theme.accent.color)
        .faithTabChrome()
    }
}
