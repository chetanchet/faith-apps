import Foundation

public protocol AppBlockerService: AnyObject {
    var authorizationStatus: BlockerAuthorizationStatus { get }
    var isShieldActive: Bool { get }
    var currentSelection: AppSelection { get }
    var usesMockPicker: Bool { get }

    func requestAuthorization() async throws
    func updateSelection(_ selection: AppSelection) throws
    func applyShield() throws
    func clearShield() throws
    func startMonitoring(_ schedules: [BlockSchedule]) throws
    func stopMonitoring() throws
}

public enum AppBlockerFactory {
    public static func make(preferMock: Bool = false) -> AppBlockerService {
        if preferMock {
            return MockAppBlockerService()
        }
        #if targetEnvironment(simulator)
        return MockAppBlockerService()
        #elseif os(iOS) && canImport(FamilyControls) && canImport(ManagedSettings)
        return FamilyControlsAppBlockerService()
        #else
        return MockAppBlockerService()
        #endif
    }
}

/// Coordinates lock state with daily completion and optional ritual windows.
public enum LockCoordinator {
    public static func shouldShield(
        policy: LockPolicy,
        dailyCompleted: Bool,
        now: Date,
        windowActive: Bool,
        lockDuringWindows: Bool
    ) -> Bool {
        switch policy {
        case .untilDailyCheckIn:
            return !dailyCompleted
        case .ritualWindowsAndDailyCheckIn:
            if lockDuringWindows && windowActive {
                return true
            }
            return !dailyCompleted
        }
    }

    public static func lockReason(
        policy: LockPolicy,
        dailyCompleted: Bool,
        windowActive: Bool,
        nextRitualTitle: String
    ) -> String {
        if policy == .ritualWindowsAndDailyCheckIn && windowActive {
            return nextRitualTitle.isEmpty ? "Ritual window" : "\(nextRitualTitle) window"
        }
        if !dailyCompleted {
            return "Daily check-in"
        }
        return ""
    }
}
