import Foundation

/// Realistic stand-in for FamilyControls so Simulator and SwiftUI Previews can
/// exercise the full lock → pray → unlock flow before Apple grants the entitlement.
public final class MockAppBlockerService: AppBlockerService, @unchecked Sendable {
    public private(set) var authorizationStatus: BlockerAuthorizationStatus
    public private(set) var isShieldActive: Bool
    public private(set) var currentSelection: AppSelection
    public var usesMockPicker: Bool { true }
    public private(set) var monitoredSchedules: [BlockSchedule]
    public private(set) var authorizationRequests: Int
    public var autoApproveAuthorization: Bool

    public init(
        authorizationStatus: BlockerAuthorizationStatus = .notDetermined,
        selection: AppSelection = .empty,
        autoApproveAuthorization: Bool = true
    ) {
        self.authorizationStatus = authorizationStatus
        self.currentSelection = selection
        self.isShieldActive = false
        self.monitoredSchedules = []
        self.authorizationRequests = 0
        self.autoApproveAuthorization = autoApproveAuthorization
    }

    public func requestAuthorization() async throws {
        authorizationRequests += 1
        if autoApproveAuthorization {
            authorizationStatus = .approved
        } else {
            authorizationStatus = .denied
            throw AppBlockerError.notAuthorized
        }
    }

    public func updateSelection(_ selection: AppSelection) throws {
        guard authorizationStatus == .approved else { throw AppBlockerError.notAuthorized }
        currentSelection = selection
    }

    public func applyShield() throws {
        guard authorizationStatus == .approved else { throw AppBlockerError.notAuthorized }
        guard !currentSelection.isEmpty else { throw AppBlockerError.emptySelection }
        isShieldActive = true
    }

    public func clearShield() throws {
        isShieldActive = false
    }

    public func startMonitoring(_ schedules: [BlockSchedule]) throws {
        guard authorizationStatus == .approved else { throw AppBlockerError.notAuthorized }
        monitoredSchedules = schedules
    }

    public func stopMonitoring() throws {
        monitoredSchedules = []
    }

    /// Completes the prayer unlock path used by tests and Simulator demos.
    public func unlockAfterCheckIn() throws {
        try clearShield()
    }
}
