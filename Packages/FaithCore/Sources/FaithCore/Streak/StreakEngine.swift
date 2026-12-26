import Foundation

public struct HeatmapDay: Hashable, Sendable, Identifiable {
    public var id: String { stamp }
    public var stamp: String
    public var date: Date
    public var completed: Bool
    public var intensity: Int

    public init(stamp: String, date: Date, completed: Bool, intensity: Int) {
        self.stamp = stamp
        self.date = date
        self.completed = completed
        self.intensity = intensity
    }
}

public struct StreakSummary: Equatable, Sendable {
    public var current: Int
    public var longest: Int
    public var completedToday: Bool
    public var totalDays: Int

    public init(current: Int, longest: Int, completedToday: Bool, totalDays: Int) {
        self.current = current
        self.longest = longest
        self.completedToday = completedToday
        self.totalDays = totalDays
    }
}

public enum StreakEngine {
    /// Current streak counts consecutive completed days ending today, or
    /// ending yesterday if today is not yet complete.
    public static func currentStreak(
        completions: Set<String>,
        today: Date = Date(),
        calendar: Calendar = .current
    ) -> Int {
        let todayStamp = DayStamp.string(from: today, calendar: calendar)
        var cursor = todayStamp
        if !completions.contains(todayStamp) {
            guard let yesterday = DayStamp.addingDays(-1, to: todayStamp, calendar: calendar) else {
                return 0
            }
            cursor = yesterday
        }
        var streak = 0
        while completions.contains(cursor) {
            streak += 1
            guard let previous = DayStamp.addingDays(-1, to: cursor, calendar: calendar) else { break }
            cursor = previous
        }
        return streak
    }

    public static func longestStreak(
        completions: Set<String>,
        calendar: Calendar = .current
    ) -> Int {
        let sorted = completions.compactMap { DayStamp.date(from: $0, calendar: calendar) }.sorted()
        guard !sorted.isEmpty else { return 0 }
        var longest = 1
        var current = 1
        for index in 1..<sorted.count {
            let previous = sorted[index - 1]
            let day = sorted[index]
            let delta = calendar.dateComponents([.day], from: previous, to: day).day ?? 0
            if delta == 1 {
                current += 1
                longest = max(longest, current)
            } else if delta > 1 {
                current = 1
            }
        }
        return longest
    }

    public static func summary(
        completions: Set<String>,
        today: Date = Date(),
        calendar: Calendar = .current
    ) -> StreakSummary {
        let todayStamp = DayStamp.string(from: today, calendar: calendar)
        return StreakSummary(
            current: currentStreak(completions: completions, today: today, calendar: calendar),
            longest: longestStreak(completions: completions, calendar: calendar),
            completedToday: completions.contains(todayStamp),
            totalDays: completions.count
        )
    }

    @discardableResult
    public static func complete(
        day: Date = Date(),
        completions: inout Set<String>,
        calendar: Calendar = .current
    ) -> StreakSummary {
        completions.insert(DayStamp.string(from: day, calendar: calendar))
        return summary(completions: completions, today: day, calendar: calendar)
    }

    /// HabitKit-style grid covering the last `weeks` weeks, oldest first,
    /// aligned so each column is a week starting on the calendar's first weekday.
    public static func heatmap(
        completions: Set<String>,
        weeks: Int = 16,
        today: Date = Date(),
        calendar: Calendar = .current
    ) -> [HeatmapDay] {
        let todayStart = calendar.startOfDay(for: today)
        let weekday = calendar.component(.weekday, from: todayStart)
        let daysFromWeekStart = (weekday - calendar.firstWeekday + 7) % 7
        let totalDays = max(weeks, 1) * 7
        guard let gridStart = calendar.date(byAdding: .day, value: -(totalDays - 1 - daysFromWeekStart), to: todayStart) else {
            return []
        }

        var days: [HeatmapDay] = []
        days.reserveCapacity(totalDays)
        for offset in 0..<totalDays {
            guard let date = calendar.date(byAdding: .day, value: offset, to: gridStart) else { continue }
            let stamp = DayStamp.string(from: date, calendar: calendar)
            let completed = completions.contains(stamp)
            let inFuture = date > todayStart
            days.append(
                HeatmapDay(
                    stamp: stamp,
                    date: date,
                    completed: completed && !inFuture,
                    intensity: inFuture ? 0 : (completed ? 3 : 0)
                )
            )
        }
        return days
    }
}
