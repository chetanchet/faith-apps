import SwiftUI
import FaithCore

struct SelahRootView: View {
    @ObservedObject var session: FaithObservableSession

    var body: some View {
        TabView {
            SelahTodayView(session: session)
                .tabItem { Label(session.ui.today, systemImage: "sun.max.fill") }
            SelahLibraryView(session: session)
                .tabItem { Label(session.copy.libraryTitle, systemImage: session.brand.iconography.librarySymbol) }
            SelahJournalView(session: session)
                .tabItem { Label(session.copy.journalTitle, systemImage: session.brand.iconography.journalSymbol) }
            SelahInsightsView(session: session)
                .tabItem { Label(session.copy.insightsTitle, systemImage: session.brand.iconography.insightsSymbol) }
            FaithSettingsView(session: session)
                .tabItem { Label(session.copy.settingsTitle, systemImage: session.brand.iconography.settingsSymbol) }
        }
        .tint(session.brand.theme.accent.color)
        .faithTabChrome()
    }
}
