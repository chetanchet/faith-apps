import Foundation

public enum DailyContentRotator {
    public static func passage(
        from library: [SacredPassage],
        on date: Date = Date(),
        salt: String,
        calendar: Calendar = .current
    ) -> SacredPassage? {
        guard !library.isEmpty else { return nil }
        let stamp = DayStamp.string(from: date, calendar: calendar)
        let index = StableHash.index(for: "\(salt)|\(stamp)", count: library.count)
        return library[index]
    }

    public static func index(
        count: Int,
        on date: Date = Date(),
        salt: String,
        calendar: Calendar = .current
    ) -> Int {
        let stamp = DayStamp.string(from: date, calendar: calendar)
        return StableHash.index(for: "\(salt)|\(stamp)", count: count)
    }

    public static func prayer(
        from prayers: [GuidedPrayer],
        slot: String,
        on date: Date = Date(),
        salt: String,
        calendar: Calendar = .current
    ) -> GuidedPrayer? {
        let matching = prayers.filter { $0.slot == slot }
        let pool = matching.isEmpty ? prayers : matching
        guard !pool.isEmpty else { return nil }
        let stamp = DayStamp.string(from: date, calendar: calendar)
        let index = StableHash.index(for: "\(salt)|prayer|\(slot)|\(stamp)", count: pool.count)
        return pool[index]
    }
}
