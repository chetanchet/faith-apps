import XCTest
@testable import FaithCore

final class MockAppBlockerTests: XCTestCase {
    func testAuthorizationSelectionShieldAndUnlockFlow() async throws {
        let blocker = MockAppBlockerService()
        XCTAssertEqual(blocker.authorizationStatus, .notDetermined)
        XCTAssertTrue(blocker.usesMockPicker)

        try await blocker.requestAuthorization()
        XCTAssertEqual(blocker.authorizationStatus, .approved)

        let selection = AppSelection(
            applicationIDs: ["instagram", "tiktok"],
            displayNames: ["Instagram", "TikTok"]
        )
        try blocker.updateSelection(selection)
        try blocker.applyShield()
        XCTAssertTrue(blocker.isShieldActive)

        try blocker.unlockAfterCheckIn()
        XCTAssertFalse(blocker.isShieldActive)
    }

    func testShieldRequiresAuthorizationAndSelection() async {
        let blocker = MockAppBlockerService()
        do {
            try blocker.applyShield()
            XCTFail("Expected authorization failure")
        } catch {
            XCTAssertEqual(error as? AppBlockerError, .notAuthorized)
        }

        try? await blocker.requestAuthorization()
        do {
            try blocker.applyShield()
            XCTFail("Expected empty selection failure")
        } catch {
            XCTAssertEqual(error as? AppBlockerError, .emptySelection)
        }
    }

    func testSessionCheckInUnlocksMockShield() async throws {
        let memory = InMemoryKeyValueStore()
        let store = AppGroupStore(suiteName: "group.test.unlock", defaults: memory)
        store.resetForTesting()
        let blocker = MockAppBlockerService()
        try await blocker.requestAuthorization()

        let controller = FaithSessionController(brand: .selah, store: store, blocker: blocker)
        let selection = AppSelection(applicationIDs: ["youtube"], displayNames: ["YouTube"])
        try controller.saveSelection(selection)
        controller.applyLockPolicy()
        XCTAssertTrue(blocker.isShieldActive)
        XCTAssertTrue(store.loadSnapshot().isLocked)

        try controller.completeDailyCheckIn()
        XCTAssertFalse(blocker.isShieldActive)
        XCTAssertTrue(store.loadSnapshot().dailyCompleted)
        XCTAssertFalse(store.loadSnapshot().isLocked)
        XCTAssertEqual(store.loadSnapshot().currentStreak, 1)
    }

    func testLockCoordinatorHonorsDailyCheckInAndWindows() {
        XCTAssertTrue(
            LockCoordinator.shouldShield(
                policy: .untilDailyCheckIn,
                dailyCompleted: false,
                now: Date(),
                windowActive: false,
                lockDuringWindows: true
            )
        )
        XCTAssertFalse(
            LockCoordinator.shouldShield(
                policy: .untilDailyCheckIn,
                dailyCompleted: true,
                now: Date(),
                windowActive: true,
                lockDuringWindows: true
            )
        )
        XCTAssertTrue(
            LockCoordinator.shouldShield(
                policy: .ritualWindowsAndDailyCheckIn,
                dailyCompleted: true,
                now: Date(),
                windowActive: true,
                lockDuringWindows: true
            )
        )
        XCTAssertFalse(
            LockCoordinator.shouldShield(
                policy: .ritualWindowsAndDailyCheckIn,
                dailyCompleted: true,
                now: Date(),
                windowActive: true,
                lockDuringWindows: false
            )
        )
    }
}
