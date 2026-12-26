import Foundation
#if canImport(WidgetKit)
import WidgetKit
#endif

public enum AppGroupKey {
    public static let snapshot = "faith.snapshot"
    public static let completionDays = "faith.completionDays"
    public static let selectedApps = "faith.selectedApps"
    public static let ritualSlots = "faith.ritualSlots"
    public static let journal = "faith.journal"
    public static let tracker = "faith.tracker"
    public static let counter = "faith.counter"
    public static let settings = "faith.settings"
    public static let onboarding = "faith.onboardingCompleted"
    public static let premium = "faith.isPremium"
}

/// Shared persistence between each host app and its WidgetKit extension.
public final class AppGroupStore: @unchecked Sendable {
    public let suiteName: String
    private let defaults: KeyValueStore
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()
    private let lock = NSLock()

    public init(suiteName: String, defaults: KeyValueStore? = nil) {
        self.suiteName = suiteName
        if let defaults {
            self.defaults = defaults
        } else if let suite = UserDefaults(suiteName: suiteName) {
            self.defaults = UserDefaultsStore(suite)
        } else {
            FaithLog.error("Unable to open App Group \(suiteName); falling back to standard defaults.")
            self.defaults = UserDefaultsStore(.standard)
        }
        encoder.dateEncodingStrategy = .iso8601
        decoder.dateDecodingStrategy = .iso8601
    }

    public static func make(for brand: FaithBrandConfig) -> AppGroupStore {
        AppGroupStore(suiteName: brand.appGroupID)
    }

    public func loadSnapshot() -> FaithSnapshot {
        decode(FaithSnapshot.self, key: AppGroupKey.snapshot) ?? .empty
    }

    public func saveSnapshot(_ snapshot: FaithSnapshot, reloadWidgets: Bool = true) {
        var copy = snapshot
        copy.updatedAt = Date()
        encode(copy, key: AppGroupKey.snapshot)
        _ = defaults.synchronize()
        if reloadWidgets {
            reloadTimelines()
        }
    }

    public func updateSnapshot(reloadWidgets: Bool = true, _ mutate: (inout FaithSnapshot) -> Void) {
        lock.lock()
        var snapshot = loadSnapshot()
        mutate(&snapshot)
        saveSnapshot(snapshot, reloadWidgets: reloadWidgets)
        lock.unlock()
    }

    public func completionDays() -> [String] {
        decode([String].self, key: AppGroupKey.completionDays) ?? loadSnapshot().completionDays
    }

    public func setCompletionDays(_ days: [String]) {
        encode(Array(Set(days)).sorted(), key: AppGroupKey.completionDays)
    }

    public func selectedApps() -> AppSelection {
        decode(AppSelection.self, key: AppGroupKey.selectedApps) ?? .empty
    }

    public func setSelectedApps(_ selection: AppSelection) {
        encode(selection, key: AppGroupKey.selectedApps)
    }

    public func ritualSlots(default fallback: [RitualSlot]) -> [RitualSlot] {
        decode([RitualSlot].self, key: AppGroupKey.ritualSlots) ?? fallback
    }

    public func setRitualSlots(_ slots: [RitualSlot]) {
        encode(slots, key: AppGroupKey.ritualSlots)
    }

    public func journalEntries() -> [JournalEntry] {
        decode([JournalEntry].self, key: AppGroupKey.journal) ?? []
    }

    public func setJournalEntries(_ entries: [JournalEntry]) {
        encode(entries, key: AppGroupKey.journal)
    }

    public func trackerState() -> DailyTrackerState {
        decode(DailyTrackerState.self, key: AppGroupKey.tracker) ?? .empty
    }

    public func setTrackerState(_ state: DailyTrackerState) {
        encode(state, key: AppGroupKey.tracker)
    }

    public func counterValue() -> Int {
        decode(Int.self, key: AppGroupKey.counter) ?? 0
    }

    public func setCounterValue(_ value: Int) {
        encode(value, key: AppGroupKey.counter)
    }

    public func settings() -> FaithSettings {
        decode(FaithSettings.self, key: AppGroupKey.settings) ?? .default
    }

    public func setSettings(_ settings: FaithSettings) {
        encode(settings, key: AppGroupKey.settings)
    }

    public func language(for brand: FaithBrandConfig, device: Locale = .current) -> FaithLanguage {
        if let code = settings().preferredLanguageCode, let match = brand.language(matching: code) {
            return match
        }
        return brand.resolvedLanguage(for: device)
    }

    public func setLanguage(_ language: FaithLanguage, for brand: FaithBrandConfig) {
        guard brand.language(matching: language.code) != nil else { return }
        var next = settings()
        next.preferredLanguageCode = language.code
        setSettings(next)
        reloadTimelines()
    }

    public func markOnboardingCompleted(_ completed: Bool) {
        encode(completed, key: AppGroupKey.onboarding)
        updateSnapshot { $0.onboardingCompleted = completed }
    }

    public func isOnboardingCompleted() -> Bool {
        decode(Bool.self, key: AppGroupKey.onboarding) ?? loadSnapshot().onboardingCompleted
    }

    public func setPremium(_ premium: Bool) {
        encode(premium, key: AppGroupKey.premium)
        updateSnapshot { $0.isPremium = premium }
    }

    public func isPremium() -> Bool {
        decode(Bool.self, key: AppGroupKey.premium) ?? loadSnapshot().isPremium
    }

    public func resetForTesting() {
        [
            AppGroupKey.snapshot,
            AppGroupKey.completionDays,
            AppGroupKey.selectedApps,
            AppGroupKey.ritualSlots,
            AppGroupKey.journal,
            AppGroupKey.tracker,
            AppGroupKey.counter,
            AppGroupKey.settings,
            AppGroupKey.onboarding,
            AppGroupKey.premium
        ].forEach { defaults.removeObject(forKey: $0) }
        _ = defaults.synchronize()
    }

    public func reloadTimelines() {
        #if canImport(WidgetKit)
        WidgetCenter.shared.reloadAllTimelines()
        #endif
    }

    private func encode<T: Encodable>(_ value: T, key: String) {
        do {
            let data = try encoder.encode(value)
            defaults.set(data, forKey: key)
        } catch {
            FaithLog.error("Failed to encode \(key): \(error.localizedDescription)")
        }
    }

    private func decode<T: Decodable>(_ type: T.Type, key: String) -> T? {
        guard let data = defaults.data(forKey: key) else { return nil }
        do {
            return try decoder.decode(type, from: data)
        } catch {
            FaithLog.error("Failed to decode \(key): \(error.localizedDescription)")
            return nil
        }
    }
}

public struct JournalEntry: Codable, Equatable, Sendable, Identifiable {
    public var id: UUID
    public var createdAt: Date
    public var title: String
    public var body: String
    public var kind: String

    public init(id: UUID = UUID(), createdAt: Date = Date(), title: String, body: String, kind: String) {
        self.id = id
        self.createdAt = createdAt
        self.title = title
        self.body = body
        self.kind = kind
    }
}

public struct DailyTrackerState: Codable, Equatable, Sendable {
    public var dayStamp: String
    public var completedIDs: [String]
    public var notes: String

    public init(dayStamp: String = "", completedIDs: [String] = [], notes: String = "") {
        self.dayStamp = dayStamp
        self.completedIDs = completedIDs
        self.notes = notes
    }

    public static let empty = DailyTrackerState()

    public func isComplete(_ id: String) -> Bool {
        completedIDs.contains(id)
    }

    public mutating func toggle(_ id: String, today: String) {
        if dayStamp != today {
            dayStamp = today
            completedIDs = []
        }
        if let index = completedIDs.firstIndex(of: id) {
            completedIDs.remove(at: index)
        } else {
            completedIDs.append(id)
        }
    }
}

public struct FaithSettings: Codable, Equatable, Sendable {
    public var latitude: Double
    public var longitude: Double
    public var locationName: String
    public var calculationMethod: String
    public var asrMadhhab: String
    public var lockDuringRitualWindows: Bool
    public var reminderEnabled: Bool
    public var preferredBibleTranslation: String
    public var preferredLanguageCode: String?

    public init(
        latitude: Double = 21.4225,
        longitude: Double = 39.8262,
        locationName: String = "Makkah",
        calculationMethod: String = "mwl",
        asrMadhhab: String = "shafi",
        lockDuringRitualWindows: Bool = true,
        reminderEnabled: Bool = true,
        preferredBibleTranslation: String = "WEB",
        preferredLanguageCode: String? = nil
    ) {
        self.latitude = latitude
        self.longitude = longitude
        self.locationName = locationName
        self.calculationMethod = calculationMethod
        self.asrMadhhab = asrMadhhab
        self.lockDuringRitualWindows = lockDuringRitualWindows
        self.reminderEnabled = reminderEnabled
        self.preferredBibleTranslation = preferredBibleTranslation
        self.preferredLanguageCode = preferredLanguageCode
    }

    public static let `default` = FaithSettings()
}
