import XCTest
@testable import FaithCore

final class DailyContentRotatorTests: XCTestCase {
    private var calendar: Calendar = {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(secondsFromGMT: 0)!
        return calendar
    }()

    private let library: [SacredPassage] = (0..<12).map { index in
        SacredPassage(
            id: "p\(index)",
            title: "Passage \(index)",
            translation: "Text \(index)",
            reference: "Ref \(index)",
            category: "test"
        )
    }

    func testSameDayAlwaysReturnsTheSamePassage() {
        let morning = date(2026, 12, 25, hour: 7)
        let evening = date(2026, 12, 25, hour: 21)
        let first = DailyContentRotator.passage(from: library, on: morning, salt: "selah", calendar: calendar)
        let second = DailyContentRotator.passage(from: library, on: evening, salt: "selah", calendar: calendar)
        XCTAssertEqual(first?.id, second?.id)
    }

    func testDifferentSaltsCanRotateDifferently() {
        let day = date(2026, 12, 25, hour: 9)
        let selah = DailyContentRotator.index(count: library.count, on: day, salt: "selah", calendar: calendar)
        let noor = DailyContentRotator.index(count: library.count, on: day, salt: "noorlock", calendar: calendar)
        // Salts are independent; they may collide, but the function must stay in range.
        XCTAssertTrue((0..<library.count).contains(selah))
        XCTAssertTrue((0..<library.count).contains(noor))
    }

    func testConsecutiveDaysAreStableAndInRange() {
        var seen: [String] = []
        for offset in 0..<20 {
            let day = calendar.date(byAdding: .day, value: offset, to: date(2026, 1, 1, hour: 8))!
            let passage = DailyContentRotator.passage(from: library, on: day, salt: "sankalp", calendar: calendar)
            XCTAssertNotNil(passage)
            seen.append(passage!.id)
            let again = DailyContentRotator.passage(from: library, on: day, salt: "sankalp", calendar: calendar)
            XCTAssertEqual(passage?.id, again?.id)
        }
        XCTAssertGreaterThan(Set(seen).count, 1)
    }

    func testEmptyLibraryReturnsNil() {
        XCTAssertNil(DailyContentRotator.passage(from: [], salt: "empty", calendar: calendar))
    }

    func testPrayerRotationPrefersMatchingSlot() {
        let prayers = [
            GuidedPrayer(id: "m1", title: "Morning", slot: "morning", body: "A", durationMinutes: 2),
            GuidedPrayer(id: "e1", title: "Evening", slot: "evening", body: "B", durationMinutes: 2)
        ]
        let prayer = DailyContentRotator.prayer(from: prayers, slot: "evening", on: date(2026, 12, 25, hour: 20), salt: "selah", calendar: calendar)
        XCTAssertEqual(prayer?.slot, "evening")
    }

    private func date(_ year: Int, _ month: Int, _ day: Int, hour: Int) -> Date {
        calendar.date(from: DateComponents(year: year, month: month, day: day, hour: hour))!
    }
}
