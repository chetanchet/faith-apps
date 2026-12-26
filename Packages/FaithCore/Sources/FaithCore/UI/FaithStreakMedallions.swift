#if canImport(SwiftUI)
import SwiftUI
#if canImport(CoreMotion) && os(iOS)
import CoreMotion
#endif

public struct FaithStreakMedallions: View {
    @Environment(\.faithTheme) private var theme
    @Environment(\.faithUI) private var ui
    public var streak: Int
    @StateObject private var tilt = FaithTiltMonitor()

    public init(streak: Int) {
        self.streak = streak
    }

    public var body: some View {
        FaithCard {
            VStack(alignment: .leading, spacing: 14) {
                FaithMicroLabel(ui.medallionsTitle)
                HStack(spacing: 12) {
                    medallion(days: 7, title: ui.medallion7)
                    medallion(days: 30, title: ui.medallion30)
                    medallion(days: 108, title: ui.medallion108)
                }
            }
        }
        .onAppear { tilt.start() }
        .onDisappear { tilt.stop() }
    }

    private func medallion(days: Int, title: String) -> some View {
        let earned = streak >= days
        return VStack(spacing: 8) {
            ZStack {
                Circle()
                    .fill(theme.surface.color.opacity(0.35))
                Circle()
                    .stroke(
                        LinearGradient(
                            colors: [
                                Color.white.opacity(earned ? 0.75 : 0.22),
                                theme.accent.color.opacity(earned ? 0.9 : 0.25),
                                Color.white.opacity(0.12)
                            ],
                            startPoint: UnitPoint(x: 0.2 + tilt.x * 0.3, y: 0.1 + tilt.y * 0.3),
                            endPoint: UnitPoint(x: 0.8 - tilt.x * 0.3, y: 0.9 - tilt.y * 0.3)
                        ),
                        lineWidth: 1.4
                    )
                Text("\(days)")
                    .font(.system(.title3, design: .serif).weight(.semibold))
                    .faithTabularDigits()
                    .foregroundStyle(earned ? theme.primary.color : theme.textSecondary.color)
            }
            .frame(width: 74, height: 74)
            .faithGlassCircle(tint: theme.accent.color.opacity(earned ? 0.38 : 0.12), interactive: false)
            .opacity(earned ? 1 : 0.62)
            Text(title)
                .font(.caption2.weight(.semibold))
                .tracking(1.2)
                .foregroundStyle(theme.textSecondary.color)
            Text(earned ? ui.medallionUnlocked : ui.medallionLocked)
                .font(.caption2)
                .foregroundStyle(earned ? theme.success.color : theme.textSecondary.color)
        }
        .frame(maxWidth: .infinity)
    }
}

@MainActor
final class FaithTiltMonitor: ObservableObject {
    @Published var x: Double = 0
    @Published var y: Double = 0
    #if canImport(CoreMotion) && os(iOS)
    private let manager = CMMotionManager()
    #endif
    private var idleTimer: Timer?

    func start() {
        #if canImport(CoreMotion) && os(iOS)
        if manager.isDeviceMotionAvailable {
            manager.deviceMotionUpdateInterval = 1.0 / 30.0
            manager.startDeviceMotionUpdates(to: .main) { [weak self] motion, _ in
                guard let motion else { return }
                self?.x = motion.attitude.roll
                self?.y = motion.attitude.pitch
            }
            return
        }
        #endif
        idleTimer?.invalidate()
        idleTimer = Timer.scheduledTimer(withTimeInterval: 1.0 / 20.0, repeats: true) { [weak self] _ in
            let t = Date().timeIntervalSinceReferenceDate
            Task { @MainActor in
                self?.x = sin(t * 0.7) * 0.18
                self?.y = cos(t * 0.5) * 0.12
            }
        }
    }

    func stop() {
        #if canImport(CoreMotion) && os(iOS)
        manager.stopDeviceMotionUpdates()
        #endif
        idleTimer?.invalidate()
        idleTimer = nil
    }
}
#endif
