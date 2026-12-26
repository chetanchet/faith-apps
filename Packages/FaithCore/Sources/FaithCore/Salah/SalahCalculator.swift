import Foundation

/// Solar prayer-time engine using the PrayTimes astronomical model:
/// Julian day, solar declination, equation of time, and hour-angle offsets.
public enum SalahCalculator {
    public static func day(
        on date: Date,
        location: GeoLocation,
        method: SalahCalculationMethod = .mwl,
        madhhab: AsrMadhhab = .shafi,
        calendar: Calendar? = nil
    ) -> SalahDay {
        var calendar = calendar ?? Calendar(identifier: .gregorian)
        if let zone = TimeZone(identifier: location.timeZoneIdentifier) {
            calendar.timeZone = zone
        }

        let startOfDay = calendar.startOfDay(for: date)
        let tzHours = Double(calendar.timeZone.secondsFromGMT(for: startOfDay)) / 3600.0
        let julian = julianDay(for: startOfDay, calendar: calendar) - location.longitude / (15.0 * 24.0)

        var portions = TimePortions()
        portions.fajr = 5
        portions.sunrise = 6
        portions.dhuhr = 12
        portions.asr = 13
        portions.sunset = 18
        portions.maghrib = 18
        portions.isha = 18

        for _ in 0..<2 {
            portions = computePortions(
                julian: julian,
                latitude: location.latitude,
                method: method,
                madhhab: madhhab,
                previous: portions
            )
        }

        func stamp(_ hours: Double) -> Date {
            // PrayTimes computes solar hours, then converts with timezone - longitude/15.
            dateFromHours(hours + tzHours - location.longitude / 15.0, on: startOfDay, calendar: calendar)
        }

        var fajr = stamp(portions.fajr)
        let sunrise = stamp(portions.sunrise)
        var dhuhr = stamp(portions.dhuhr)
        let asr = stamp(portions.asr)
        let sunset = stamp(portions.sunset)
        var maghrib = stamp(portions.maghrib)
        var isha = stamp(portions.isha)

        // Small ihtiyat so Dhuhr is not announced before the sun has passed zenith.
        dhuhr = dhuhr.addingTimeInterval(2 * 60)
        if method.maghribAngle == nil {
            maghrib = sunset
        }
        if let interval = method.ishaIntervalMinutes {
            isha = maghrib.addingTimeInterval(TimeInterval(interval * 60))
        }

        // Guard against inverted polar estimates by keeping chronological order.
        if fajr >= sunrise { fajr = sunrise.addingTimeInterval(-90 * 60) }
        if maghrib <= asr { maghrib = asr.addingTimeInterval(60 * 60) }
        if isha <= maghrib { isha = maghrib.addingTimeInterval(90 * 60) }

        let times = [
            SalahTime(name: .fajr, date: fajr),
            SalahTime(name: .sunrise, date: sunrise),
            SalahTime(name: .dhuhr, date: dhuhr),
            SalahTime(name: .asr, date: asr),
            SalahTime(name: .maghrib, date: maghrib),
            SalahTime(name: .isha, date: isha)
        ]
        return SalahDay(date: startOfDay, times: times, method: method, madhhab: madhhab)
    }

    public static func nextObligatory(
        after now: Date,
        location: GeoLocation,
        method: SalahCalculationMethod,
        madhhab: AsrMadhhab
    ) -> SalahTime? {
        let today = day(on: now, location: location, method: method, madhhab: madhhab)
        if let upcoming = today.obligatory.first(where: { $0.date > now }) {
            return upcoming
        }
        var calendar = Calendar(identifier: .gregorian)
        if let zone = TimeZone(identifier: location.timeZoneIdentifier) {
            calendar.timeZone = zone
        }
        guard let tomorrow = calendar.date(byAdding: .day, value: 1, to: now) else { return nil }
        return day(on: tomorrow, location: location, method: method, madhhab: madhhab)
            .obligatory
            .first
    }

    public static func isInsidePrayerWindow(
        now: Date,
        location: GeoLocation,
        method: SalahCalculationMethod,
        madhhab: AsrMadhhab,
        windowMinutes: Int = 25
    ) -> Bool {
        let today = day(on: now, location: location, method: method, madhhab: madhhab)
        for salah in today.obligatory {
            let end = salah.date.addingTimeInterval(TimeInterval(windowMinutes * 60))
            if now >= salah.date && now < end {
                return true
            }
        }
        return false
    }

    // MARK: - Astronomy

    private struct TimePortions {
        var fajr = 5.0
        var sunrise = 6.0
        var dhuhr = 12.0
        var asr = 13.0
        var sunset = 18.0
        var maghrib = 18.0
        var isha = 18.0
    }

    private struct SunPosition {
        var declination: Double
        var equationOfTime: Double
    }

    private static func computePortions(
        julian: Double,
        latitude: Double,
        method: SalahCalculationMethod,
        madhhab: AsrMadhhab,
        previous: TimePortions
    ) -> TimePortions {
        var result = previous
        result.dhuhr = midDay(julian: julian, time: previous.dhuhr / 24)
        result.sunrise = sunAngleTime(angle: 0.833, julian: julian, latitude: latitude, time: previous.sunrise / 24, clockwise: false)
            ?? previous.sunrise
        result.sunset = sunAngleTime(angle: 0.833, julian: julian, latitude: latitude, time: previous.sunset / 24, clockwise: true)
            ?? previous.sunset
        result.fajr = sunAngleTime(angle: method.fajrAngle, julian: julian, latitude: latitude, time: previous.fajr / 24, clockwise: false)
            ?? (result.sunrise - 1.5)
        result.asr = asrTime(factor: madhhab.shadowFactor, julian: julian, latitude: latitude, time: previous.asr / 24)
            ?? (result.dhuhr + 3)
        if let maghribAngle = method.maghribAngle {
            result.maghrib = sunAngleTime(angle: maghribAngle, julian: julian, latitude: latitude, time: previous.maghrib / 24, clockwise: true)
                ?? result.sunset
        } else {
            result.maghrib = result.sunset
        }
        if let ishaAngle = method.ishaAngle {
            result.isha = sunAngleTime(angle: ishaAngle, julian: julian, latitude: latitude, time: previous.isha / 24, clockwise: true)
                ?? (result.sunset + 1.5)
        } else {
            result.isha = result.maghrib + 1.5
        }
        return result
    }

    private static func midDay(julian: Double, time: Double) -> Double {
        let eqt = sunPosition(julian + time).equationOfTime
        return fixHour(12 - eqt)
    }

    private static func sunAngleTime(
        angle: Double,
        julian: Double,
        latitude: Double,
        time: Double,
        clockwise: Bool
    ) -> Double? {
        let decl = sunPosition(julian + time).declination
        let noon = midDay(julian: julian, time: time)
        let numerator = -sinDegrees(angle) - sinDegrees(decl) * sinDegrees(latitude)
        let denominator = cosDegrees(decl) * cosDegrees(latitude)
        guard abs(denominator) > 1e-9 else { return nil }
        let ratio = numerator / denominator
        guard ratio >= -1, ratio <= 1 else { return nil }
        let hourAngle = (1.0 / 15.0) * acosDegrees(ratio)
        return noon + (clockwise ? hourAngle : -hourAngle)
    }

    private static func asrTime(factor: Double, julian: Double, latitude: Double, time: Double) -> Double? {
        let decl = sunPosition(julian + time).declination
        let angle = -acotDegrees(factor + tanDegrees(abs(latitude - decl)))
        return sunAngleTime(angle: angle, julian: julian, latitude: latitude, time: time, clockwise: true)
    }

    private static func sunPosition(_ julian: Double) -> SunPosition {
        let d = julian - 2_451_545.0
        let g = fixAngle(357.529 + 0.98560028 * d)
        let q = fixAngle(280.459 + 0.98564736 * d)
        let l = fixAngle(q + 1.915 * sinDegrees(g) + 0.020 * sinDegrees(2 * g))
        let e = 23.439 - 0.00000036 * d
        let ra = fixHour(atan2Degrees(y: cosDegrees(e) * sinDegrees(l), x: cosDegrees(l)) / 15)
        let eqt = q / 15 - ra
        let decl = asinDegrees(sinDegrees(e) * sinDegrees(l))
        return SunPosition(declination: decl, equationOfTime: eqt)
    }

    private static func julianDay(for startOfDay: Date, calendar: Calendar) -> Double {
        let comps = calendar.dateComponents([.year, .month, .day], from: startOfDay)
        var year = comps.year ?? 2000
        var month = comps.month ?? 1
        let day = Double(comps.day ?? 1)
        if month <= 2 {
            year -= 1
            month += 12
        }
        let a = floor(Double(year) / 100)
        let b = 2 - a + floor(a / 4)
        return floor(365.25 * Double(year + 4716)) + floor(30.6001 * Double(month + 1)) + day + b - 1524.5
    }

    private static func dateFromHours(_ hours: Double, on startOfDay: Date, calendar: Calendar) -> Date {
        var remaining = hours
        var dayOffset = 0
        while remaining >= 24 {
            remaining -= 24
            dayOffset += 1
        }
        while remaining < 0 {
            remaining += 24
            dayOffset -= 1
        }
        let hour = Int(floor(remaining))
        let minuteFloat = (remaining - Double(hour)) * 60
        let minute = Int(floor(minuteFloat))
        let second = Int(((minuteFloat - Double(minute)) * 60).rounded())
        let day = calendar.date(byAdding: .day, value: dayOffset, to: startOfDay) ?? startOfDay
        var comps = calendar.dateComponents([.year, .month, .day], from: day)
        comps.hour = min(hour, 23)
        comps.minute = min(minute, 59)
        comps.second = min(max(second, 0), 59)
        return calendar.date(from: comps) ?? startOfDay
    }

    private static func fixAngle(_ angle: Double) -> Double {
        var value = angle.truncatingRemainder(dividingBy: 360)
        if value < 0 { value += 360 }
        return value
    }

    private static func fixHour(_ hour: Double) -> Double {
        var value = hour.truncatingRemainder(dividingBy: 24)
        if value < 0 { value += 24 }
        return value
    }

    private static func sinDegrees(_ degrees: Double) -> Double { sin(degrees * .pi / 180) }
    private static func cosDegrees(_ degrees: Double) -> Double { cos(degrees * .pi / 180) }
    private static func tanDegrees(_ degrees: Double) -> Double { tan(degrees * .pi / 180) }
    private static func asinDegrees(_ value: Double) -> Double { asin(max(-1, min(1, value))) * 180 / .pi }
    private static func acosDegrees(_ value: Double) -> Double { acos(max(-1, min(1, value))) * 180 / .pi }
    private static func atan2Degrees(y: Double, x: Double) -> Double { atan2(y, x) * 180 / .pi }
    private static func acotDegrees(_ value: Double) -> Double { atan(1 / value) * 180 / .pi }
}
