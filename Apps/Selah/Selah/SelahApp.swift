import SwiftUI
import FaithCore

@main
struct SelahApp: App {
    @StateObject private var session = FaithObservableSession(
        brand: .selah,
        dailyLibrary: SelahLibrary.verses
    )

    var body: some Scene {
        WindowGroup {
            FaithAppGate(session: session) {
                SelahRootView(session: session)
            }
            .onAppear {
                SelahHaptics.install()
                session.refresh(library: SelahLibrary.verses)
            }
        }
    }
}
