import SwiftUI
import FaithCore

@main
struct SankalpApp: App {
    @StateObject private var session = FaithObservableSession(
        brand: .sankalp,
        dailyLibrary: SankalpLibrary.shlokas
    )

    var body: some Scene {
        WindowGroup {
            FaithAppGate(session: session) {
                SankalpRootView(session: session)
            }
            .onAppear {
                SankalpHaptics.install()
                session.refresh(library: SankalpLibrary.shlokas)
            }
        }
    }
}
