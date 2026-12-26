import SwiftUI
import FaithCore

struct SankalpRootView: View {
    @ObservedObject var session: FaithObservableSession

    var body: some View {
        TabView {
            SankalpTodayView(session: session)
                .tabItem { Label(session.ui.today, systemImage: "sun.horizon.fill") }
            SankalpMalaView(session: session)
                .tabItem { Label(session.ui.tabMala, systemImage: "circle.circle.fill") }
            SankalpLibraryView(session: session)
                .tabItem { Label(session.copy.libraryTitle, systemImage: session.brand.iconography.librarySymbol) }
            SankalpJournalView(session: session)
                .tabItem { Label(session.copy.journalTitle, systemImage: "leaf.fill") }
            FaithSettingsView(session: session)
                .tabItem { Label(session.copy.settingsTitle, systemImage: session.brand.iconography.settingsSymbol) }
        }
        .tint(session.brand.theme.accent.color)
        .faithTabChrome()
    }
}
