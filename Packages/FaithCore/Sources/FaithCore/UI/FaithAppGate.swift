#if canImport(SwiftUI)
import SwiftUI

public struct FaithAppGate<Home: View>: View {
    @ObservedObject public var session: FaithObservableSession
    public var home: Home

    public init(session: FaithObservableSession, @ViewBuilder home: () -> Home) {
        self.session = session
        self.home = home()
    }

    public var body: some View {
        Group {
            if session.onboardingCompleted {
                home
            } else {
                OnboardingFlowView(session: session) {}
            }
        }
        .faithStyled(session.brand, language: session.language)
    }
}

public struct CheckInBar: View {
    @Environment(\.faithBrand) private var brand
    @Environment(\.faithUI) private var ui
    @ObservedObject public var session: FaithObservableSession

    public init(session: FaithObservableSession) {
        self.session = session
    }

    public var body: some View {
        FaithGlassGroup(spacing: 12) {
            VStack(spacing: 10) {
                LockStatusBanner(isLocked: session.snapshot.isLocked, reason: session.localizedLockReason)
                if session.snapshot.dailyCompleted {
                    Text(brand.copy.checkInComplete)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(brand.theme.success.color)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 4)
                } else {
                    FaithPrimaryButton(brand.copy.checkInAction, symbol: brand.iconography.checkInSymbol) {
                        session.completeCheckIn()
                    }
                }
            }
        }
    }
}
#endif
