import Foundation

public struct NextRitual: Equatable, Sendable {
    public var title: String
    public var date: Date
    public var slotID: String

    public init(title: String, date: Date, slotID: String) {
        self.title = title
        self.date = date
        self.slotID = slotID
    }
}

public enum RitualScheduler {
    public static func nextSlot(
        from slots: [RitualSlot],
        now: Date = Date(),
        calendar: Calendar = .current
    ) -> NextRitual? {
        let todaySlots: [(RitualSlot, Date)] = slots.compactMap { slot in
            guard let date = slot.date(on: now, calendar: calendar) else { return nil }
            return (slot, date)
        }.sorted { $0.1 < $1.1 }

        if let upcoming = todaySlots.first(where: { $0.1 > now }) {
            return NextRitual(title: upcoming.0.title, date: upcoming.1, slotID: upcoming.0.id)
        }

        guard let tomorrow = calendar.date(byAdding: .day, value: 1, to: now),
              let first = slots.sorted(by: { ($0.hour, $0.minute) < ($1.hour, $1.minute) }).first,
              let date = first.date(on: tomorrow, calendar: calendar) else {
            return nil
        }
        return NextRitual(title: first.title, date: date, slotID: first.id)
    }

    public static func isInsideWindow(
        slots: [RitualSlot],
        now: Date = Date(),
        windowMinutes: Int = 30,
        calendar: Calendar = .current
    ) -> Bool {
        for slot in slots {
            guard let start = slot.date(on: now, calendar: calendar),
                  let end = calendar.date(byAdding: .minute, value: windowMinutes, to: start) else {
                continue
            }
            if now >= start && now < end {
                return true
            }
        }
        return false
    }

    public static func schedules(
        from slots: [RitualSlot],
        windowMinutes: Int = 30,
        now: Date = Date(),
        calendar: Calendar = .current
    ) -> [BlockSchedule] {
        slots.compactMap { slot in
            guard let start = slot.date(on: now, calendar: calendar),
                  let end = calendar.date(byAdding: .minute, value: windowMinutes, to: start) else {
                return nil
            }
            return BlockSchedule(start: start, end: end, repeatsDaily: true, label: slot.title)
        }
    }
}
