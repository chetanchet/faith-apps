import SwiftUI
import FaithCore

@main
struct NoorLockApp: App {
    @StateObject private var session = FaithObservableSession(
        brand: .noorLock,
        dailyLibrary: NoorLibrary.ayahs
    )

    var body: some Scene {
        WindowGroup {
            FaithAppGate(session: session) {
                NoorRootView(session: session)
            }
            .onAppear {
                NoorHaptics.install()
                session.refresh(library: NoorLibrary.ayahs)
            }
        }
    }
}
