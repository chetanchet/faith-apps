#if canImport(SwiftUI)
import SwiftUI

public struct FaithTodayHero: View {
    @Environment(\.faithTheme) private var theme
    @Environment(\.faithBrand) private var brand
    @Environment(\.faithUI) private var ui
    @ObservedObject public var session: FaithObservableSession
    @State private var showBloom = false

    public init(session: FaithObservableSession) {
        self.session = session
    }

    public var body: some View {
        FaithCard {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    FaithMicroLabel(session.snapshot.isLocked ? ui.locked : ui.open)
                    Spacer()
                    FaithMicroLabel(String(format: ui.dayStreakMicro, session.snapshot.currentStreak))
                }

                HStack(alignment: .top, spacing: 12) {
                    Image(systemName: session.snapshot.isLocked ? brand.iconography.lockSymbol : "lock.open.fill")
                        .font(.title2)
                        .foregroundStyle(session.snapshot.isLocked ? theme.locked.color : theme.success.color)
                    VStack(alignment: .leading, spacing: 4) {
                        Text(session.snapshot.isLocked ? brand.copy.lockedBanner : brand.copy.unlockedBanner)
                            .font(.headline)
                            .foregroundStyle(theme.textPrimary.color)
                        if session.snapshot.isLocked, !session.localizedLockReason.isEmpty {
                            Text(session.localizedLockReason)
                                .font(.caption)
                                .foregroundStyle(theme.textSecondary.color)
                        }
                    }
                    Spacer()
                }

                VStack(alignment: .leading, spacing: 6) {
                    FaithMicroLabel(brand.copy.nextRitualLabel)
                    CountdownLabel(date: session.snapshot.nextRitualDate, title: session.localizedNextRitualTitle)
                        .font(.system(.title2, design: .serif).weight(.semibold))
                        .foregroundStyle(theme.primary.color)
                        .faithTabularDigits()
                }

                if session.snapshot.dailyCompleted {
                    Text(brand.copy.checkInComplete)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(theme.success.color)
                        .frame(maxWidth: .infinity, alignment: .leading)
                } else {
                    HoldToUnlockButton(title: ui.holdToUnlock, symbol: brand.iconography.checkInSymbol) {
                        session.completeCheckIn()
                        showBloom = true
                    }
                    Text(ui.holdToUnlockHint)
                        .font(.caption)
                        .foregroundStyle(theme.textSecondary.color)
                }
            }
        }
        .overlay {
            if showBloom {
                UnlockBloomOverlay()
                    .allowsHitTesting(false)
                    .onAppear {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.9) {
                            showBloom = false
                        }
                    }
            }
        }
    }
}

private struct UnlockBloomOverlay: View {
    @Environment(\.faithTheme) private var theme
    @State private var expand = false

    var body: some View {
        Circle()
            .fill(
                RadialGradient(
                    colors: [theme.accent.color.opacity(0.55), .clear],
                    center: .center,
                    startRadius: 8,
                    endRadius: expand ? 220 : 20
                )
            )
            .scaleEffect(expand ? 1.4 : 0.4)
            .opacity(expand ? 0 : 1)
            .onAppear {
                withAnimation(.easeOut(duration: 0.85)) {
                    expand = true
                }
            }
    }
}

public struct FaithTodaySecondaryDeck<Scripture: View, Schedule: View, Streak: View>: View {
    @Environment(\.faithUI) private var ui
    public var scripture: Scripture
    public var schedule: Schedule
    public var streak: Streak

    public init(
        @ViewBuilder scripture: () -> Scripture,
        @ViewBuilder schedule: () -> Schedule,
        @ViewBuilder streak: () -> Streak
    ) {
        self.scripture = scripture()
        self.schedule = schedule()
        self.streak = streak()
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            FaithMicroLabel(ui.moreToday)
            Text(ui.swipeHint)
                .font(.caption)
                .foregroundStyle(.secondary)
            TabView {
                scripture
                    .padding(.horizontal, 2)
                schedule
                    .padding(.horizontal, 2)
                streak
                    .padding(.horizontal, 2)
            }
            #if os(iOS)
            .tabViewStyle(.page(indexDisplayMode: .automatic))
            #endif
            .frame(minHeight: 280)
        }
    }
}
#endif
