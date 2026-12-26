import Foundation

#if os(iOS) && canImport(FamilyControls) && canImport(ManagedSettings)
import FamilyControls
import ManagedSettings
#if canImport(DeviceActivity)
import DeviceActivity
#endif

/// Real Screen Time implementation. Requires the Family Controls entitlement
/// and a physical device (or an entitled development build).
public final class FamilyControlsAppBlockerService: AppBlockerService, @unchecked Sendable {
    private let managedStore = ManagedSettingsStore()
    #if canImport(DeviceActivity)
    private let activityCenter = DeviceActivityCenter()
    #endif
    private var selection = FamilyActivitySelection()
    public private(set) var currentSelection: AppSelection = .empty
    public private(set) var isShieldActive = false
    public var usesMockPicker: Bool { false }

    public init() {}

    public var authorizationStatus: BlockerAuthorizationStatus {
        switch AuthorizationCenter.shared.authorizationStatus {
        case .notDetermined:
            return .notDetermined
        case .denied:
            return .denied
        case .approved:
            return .approved
        case .approvedWithDataAccess:
            return .approved
        @unknown default:
            return .unavailable
        }
    }

    public func requestAuthorization() async throws {
        do {
            try await AuthorizationCenter.shared.requestAuthorization(for: .individual)
        } catch {
            throw AppBlockerError.underlying(error.localizedDescription)
        }
        if authorizationStatus != .approved {
            throw AppBlockerError.notAuthorized
        }
    }

    public func updateSelection(_ selection: AppSelection) throws {
        currentSelection = selection
        if let data = selection.encodedSelection {
            do {
                self.selection = try JSONDecoder().decode(FamilyActivitySelection.self, from: data)
            } catch {
                throw AppBlockerError.underlying("Could not decode FamilyActivitySelection.")
            }
        }
    }

    public func applyShield() throws {
        guard authorizationStatus == .approved else { throw AppBlockerError.notAuthorized }
        managedStore.shield.applications = selection.applicationTokens.isEmpty ? nil : selection.applicationTokens
        if selection.categoryTokens.isEmpty {
            managedStore.shield.applicationCategories = nil
        } else {
            managedStore.shield.applicationCategories = .specific(selection.categoryTokens)
        }
        managedStore.shield.webDomains = selection.webDomainTokens.isEmpty ? nil : selection.webDomainTokens
        isShieldActive = true
    }

    public func clearShield() throws {
        managedStore.shield.applications = nil
        managedStore.shield.applicationCategories = nil
        managedStore.shield.webDomains = nil
        managedStore.clearAllSettings()
        isShieldActive = false
    }

    public func startMonitoring(_ schedules: [BlockSchedule]) throws {
        #if canImport(DeviceActivity)
        stopMonitoringQuietly()
        let calendar = Calendar.current
        for (index, schedule) in schedules.enumerated() {
            let start = calendar.dateComponents([.hour, .minute], from: schedule.start)
            let end = calendar.dateComponents([.hour, .minute], from: schedule.end)
            let activitySchedule = DeviceActivitySchedule(
                intervalStart: start,
                intervalEnd: end,
                repeats: schedule.repeatsDaily
            )
            let name = DeviceActivityName("faith.lock.\(index)")
            do {
                try activityCenter.startMonitoring(name, during: activitySchedule)
            } catch {
                throw AppBlockerError.underlying(error.localizedDescription)
            }
        }
        #endif
    }

    public func stopMonitoring() throws {
        #if canImport(DeviceActivity)
        stopMonitoringQuietly()
        #endif
    }

    #if canImport(DeviceActivity)
    private func stopMonitoringQuietly() {
        activityCenter.stopMonitoring()
    }
    #endif

    public func persist(selection: FamilyActivitySelection) {
        self.selection = selection
        let encoded = try? JSONEncoder().encode(selection)
        currentSelection = AppSelection(
            applicationIDs: selection.applicationTokens.map { "\($0.hashValue)" },
            displayNames: Array(repeating: "Selected app", count: selection.applicationTokens.count),
            encodedSelection: encoded
        )
    }
}
#endif
