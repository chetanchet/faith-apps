import XCTest
@testable import FaithCore

final class StreakEngineTests: XCTestCase {
    private var calendar: Calendar = {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(secondsFromGMT: 0)!
        calendar.firstWeekday = 1
        return calendar
    }()

    func testCurrentStreakCountsThroughToday() {
        let today = date(2026, 12, 25)
        let completions: Set<String> = ["2026-12-23", "2026-12-24", "2026-12-25"]
        XCTAssertEqual(StreakEngine.currentStreak(completions: completions, today: today, calendar: calendar), 3)
    }

    func testCurrentStreakHoldsIfTodayIsStillOpen() {
        let today = date(2026, 12, 25)
        let completions: Set<String> = ["2026-12-23", "2026-12-24"]
        XCTAssertEqual(StreakEngine.currentStreak(completions: completions, today: today, calendar: calendar), 2)
    }

    func testCurrentStreakResetsAfterAMissedDay() {
        let today = date(2026, 12, 25)
        let completions: Set<String> = ["2026-12-22", "2026-12-23"]
        XCTAssertEqual(StreakEngine.currentStreak(completions: completions, today: today, calendar: calendar), 0)
    }

    func testLongestStreakFindsBestRun() {
        let completions: Set<String> = [
            "2026-12-01", "2026-12-02",
            "2026-12-10", "2026-12-11", "2026-12-12", "2026-12-13"
        ]
        XCTAssertEqual(StreakEngine.longestStreak(completions: completions, calendar: calendar), 4)
    }

    func testCompleteInsertsTodayAndUpdatesSummary() {
        var completions: Set<String> = ["2026-12-24"]
        let today = date(2026, 12, 25)
        let summary = StreakEngine.complete(day: today, completions: &completions, calendar: calendar)
        XCTAssertTrue(completions.contains("2026-12-25"))
        XCTAssertEqual(summary.current, 2)
        XCTAssertTrue(summary.completedToday)
    }

    func testHeatmapCoversWholeWeeksAndMarksCompletions() {
        let today = date(2026, 12, 25)
        let days = StreakEngine.heatmap(completions: ["2026-12-25"], weeks: 4, today: today, calendar: calendar)
        XCTAssertEqual(days.count, 28)
        XCTAssertEqual(days.filter(\.completed).count, 1)
        XCTAssertTrue(days.contains(where: { $0.stamp == "2026-12-25" && $0.completed }))
    }

    private func date(_ year: Int, _ month: Int, _ day: Int) -> Date {
        calendar.date(from: DateComponents(year: year, month: month, day: day))!
    }
}
