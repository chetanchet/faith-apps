import XCTest
@testable import FaithCore

final class AppGroupStoreTests: XCTestCase {
    private var store: AppGroupStore!
    private var memory: InMemoryKeyValueStore!

    override func setUp() {
        super.setUp()
        memory = InMemoryKeyValueStore()
        store = AppGroupStore(suiteName: "group.test.faith.\(UUID().uuidString)", defaults: memory)
        store.resetForTesting()
    }

    func testSnapshotRoundTrip() {
        var snapshot = FaithSnapshot.empty
        snapshot.currentStreak = 4
        snapshot.dailyCompleted = true
        snapshot.isLocked = false
        snapshot.dailyReference = "Psalm 46:10"
        snapshot.nextRitualTitle = "Evening Prayer"
        store.saveSnapshot(snapshot, reloadWidgets: false)

        let loaded = store.loadSnapshot()
        XCTAssertEqual(loaded.currentStreak, 4)
        XCTAssertTrue(loaded.dailyCompleted)
        XCTAssertFalse(loaded.isLocked)
        XCTAssertEqual(loaded.dailyReference, "Psalm 46:10")
        XCTAssertEqual(loaded.nextRitualTitle, "Evening Prayer")
    }

    func testCompletionDaysAndSelectionPersist() {
        store.setCompletionDays(["2026-12-24", "2026-12-25", "2026-12-24"])
        XCTAssertEqual(store.completionDays(), ["2026-12-24", "2026-12-25"])

        let selection = AppSelection(applicationIDs: ["instagram", "youtube"], displayNames: ["Instagram", "YouTube"])
        store.setSelectedApps(selection)
        XCTAssertEqual(store.selectedApps(), selection)
    }

    func testJournalTrackerAndSettingsPersist() {
        store.setJournalEntries([JournalEntry(title: "Mom", body: "Healing", kind: "intention")])
        XCTAssertEqual(store.journalEntries().first?.title, "Mom")

        var tracker = DailyTrackerState(dayStamp: "2026-12-25")
        tracker.toggle("fajr", today: "2026-12-25")
        store.setTrackerState(tracker)
        XCTAssertTrue(store.trackerState().isComplete("fajr"))

        var settings = FaithSettings.default
        settings.calculationMethod = "isna"
        settings.preferredBibleTranslation = "KJV"
        store.setSettings(settings)
        XCTAssertEqual(store.settings().calculationMethod, "isna")
        XCTAssertEqual(store.settings().preferredBibleTranslation, "KJV")
    }

    func testOnboardingAndPremiumFlags() {
        XCTAssertFalse(store.isOnboardingCompleted())
        store.markOnboardingCompleted(true)
        XCTAssertTrue(store.isOnboardingCompleted())
        store.setPremium(true)
        XCTAssertTrue(store.isPremium())
        XCTAssertTrue(store.loadSnapshot().isPremium)
    }
}
