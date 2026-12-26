import XCTest
@testable import FaithCore

final class SalahCalculatorTests: XCTestCase {
    func testMakkahTimesAreChronological() {
        let day = SalahCalculator.day(
            on: date(2026, 3, 20, zone: "Asia/Riyadh"),
            location: .makkah,
            method: .makkah,
            madhhab: .shafi
        )
        assertChronological(day)
        XCTAssertEqual(day.obligatory.count, 5)
    }

    func testNewYorkAndLondonTimesAreChronological() {
        let newYork = SalahCalculator.day(
            on: date(2026, 6, 21, zone: "America/New_York"),
            location: .newYork,
            method: .isna,
            madhhab: .shafi
        )
        let london = SalahCalculator.day(
            on: date(2026, 12, 21, zone: "Europe/London"),
            location: .london,
            method: .mwl,
            madhhab: .hanafi
        )
        assertChronological(newYork)
        assertChronological(london)
    }

    func testMWLFajrIsEarlierThanISNA() {
        let when = date(2026, 4, 10, zone: "America/New_York")
        let mwl = SalahCalculator.day(on: when, location: .newYork, method: .mwl, madhhab: .shafi)
        let isna = SalahCalculator.day(on: when, location: .newYork, method: .isna, madhhab: .shafi)
        XCTAssertLessThan(mwl.time(for: .fajr)!, isna.time(for: .fajr)!)
    }

    func testHanafiAsrIsLaterThanShafi() {
        let when = date(2026, 4, 10, zone: "Asia/Karachi")
        let shafi = SalahCalculator.day(on: when, location: .karachi, method: .karachi, madhhab: .shafi)
        let hanafi = SalahCalculator.day(on: when, location: .karachi, method: .karachi, madhhab: .hanafi)
        XCTAssertGreaterThan(hanafi.time(for: .asr)!, shafi.time(for: .asr)!)
    }

    func testMakkahIshaIsNinetyMinutesAfterMaghrib() {
        let day = SalahCalculator.day(
            on: date(2026, 1, 15, zone: "Asia/Riyadh"),
            location: .makkah,
            method: .makkah,
            madhhab: .shafi
        )
        let maghrib = day.time(for: .maghrib)!
        let isha = day.time(for: .isha)!
        XCTAssertEqual(isha.timeIntervalSince(maghrib), 90 * 60, accuracy: 1)
    }

    func testNextObligatoryAfterIshaIsTomorrowFajr() {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(identifier: "Asia/Riyadh")!
        let day = SalahCalculator.day(on: date(2026, 5, 1, zone: "Asia/Riyadh"), location: .makkah, method: .mwl, madhhab: .shafi)
        let afterIsha = day.time(for: .isha)!.addingTimeInterval(60)
        let next = SalahCalculator.nextObligatory(after: afterIsha, location: .makkah, method: .mwl, madhhab: .shafi)
        XCTAssertEqual(next?.name, .fajr)
        XCTAssertGreaterThan(next!.date, afterIsha)
    }

    func testDhuhrFallsNearLocalMidday() {
        let day = SalahCalculator.day(
            on: date(2026, 3, 20, zone: "Asia/Riyadh"),
            location: .makkah,
            method: .mwl,
            madhhab: .shafi
        )
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(identifier: "Asia/Riyadh")!
        let hour = calendar.component(.hour, from: day.time(for: .dhuhr)!)
        XCTAssertTrue((11...13).contains(hour), "Dhuhr hour was \(hour)")
    }

    private func assertChronological(_ day: SalahDay) {
        let fajr = day.time(for: .fajr)!
        let sunrise = day.time(for: .sunrise)!
        let dhuhr = day.time(for: .dhuhr)!
        let asr = day.time(for: .asr)!
        let maghrib = day.time(for: .maghrib)!
        let isha = day.time(for: .isha)!
        XCTAssertLessThan(fajr, sunrise)
        XCTAssertLessThan(sunrise, dhuhr)
        XCTAssertLessThan(dhuhr, asr)
        XCTAssertLessThan(asr, maghrib)
        XCTAssertLessThan(maghrib, isha)
    }

    private func date(_ year: Int, _ month: Int, _ day: Int, zone: String) -> Date {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(identifier: zone)!
        return calendar.date(from: DateComponents(year: year, month: month, day: day, hour: 12))!
    }
}
