import Foundation

public enum FaithTradition: String, Codable, Sendable, CaseIterable {
    case christian
    case muslim
    case hindu
}

public enum LockPolicy: String, Codable, Sendable {
    /// Shield stays on until the daily prayer / devotion check-in is complete.
    case untilDailyCheckIn
    /// Shield is on during ritual windows, and also until the daily check-in.
    case ritualWindowsAndDailyCheckIn
}

public struct RitualSlot: Hashable, Codable, Sendable, Identifiable {
    public var id: String
    public var title: String
    public var hour: Int
    public var minute: Int

    public init(id: String, title: String, hour: Int, minute: Int) {
        self.id = id
        self.title = title
        self.hour = hour
        self.minute = minute
    }

    public func date(on day: Date, calendar: Calendar = .current) -> Date? {
        calendar.date(bySettingHour: hour, minute: minute, second: 0, of: day)
    }
}

public struct FaithBrandConfig: Hashable, Sendable {
    public var tradition: FaithTradition
    public var appName: String
    public var tagline: String
    public var bundleIdentifier: String
    public var widgetBundleIdentifier: String
    public var appGroupID: String
    public var weeklyProductID: String
    public var annualProductID: String
    public var subscriptionGroupName: String
    public var theme: FaithTheme
    public var copy: FaithCopy
    public var iconography: FaithIconography
    public var lockPolicy: LockPolicy
    public var defaultRitualSlots: [RitualSlot]
    public var widgetKinds: FaithWidgetKinds
    public var contentSalt: String

    public init(
        tradition: FaithTradition,
        appName: String,
        tagline: String,
        bundleIdentifier: String,
        widgetBundleIdentifier: String,
        appGroupID: String,
        weeklyProductID: String,
        annualProductID: String,
        subscriptionGroupName: String,
        theme: FaithTheme,
        copy: FaithCopy,
        iconography: FaithIconography,
        lockPolicy: LockPolicy,
        defaultRitualSlots: [RitualSlot],
        widgetKinds: FaithWidgetKinds,
        contentSalt: String
    ) {
        self.tradition = tradition
        self.appName = appName
        self.tagline = tagline
        self.bundleIdentifier = bundleIdentifier
        self.widgetBundleIdentifier = widgetBundleIdentifier
        self.appGroupID = appGroupID
        self.weeklyProductID = weeklyProductID
        self.annualProductID = annualProductID
        self.subscriptionGroupName = subscriptionGroupName
        self.theme = theme
        self.copy = copy
        self.iconography = iconography
        self.lockPolicy = lockPolicy
        self.defaultRitualSlots = defaultRitualSlots
        self.widgetKinds = widgetKinds
        self.contentSalt = contentSalt
    }
}

public struct FaithWidgetKinds: Hashable, Sendable {
    public var daily: String
    public var streak: String
    public var countdown: String

    public init(daily: String, streak: String, countdown: String) {
        self.daily = daily
        self.streak = streak
        self.countdown = countdown
    }
}

public extension FaithBrandConfig {
    static let selah = FaithBrandConfig(
        tradition: .christian,
        appName: "Selah",
        tagline: "Pause. Pray. Then pick up the phone.",
        bundleIdentifier: "com.faithapps.selah",
        widgetBundleIdentifier: "com.faithapps.selah.widgets",
        appGroupID: "group.com.faithapps.selah",
        weeklyProductID: "com.faithapps.selah.weekly",
        annualProductID: "com.faithapps.selah.annual",
        subscriptionGroupName: "Selah Premium",
        theme: .selah,
        copy: .selah,
        iconography: .selah,
        lockPolicy: .untilDailyCheckIn,
        defaultRitualSlots: [
            RitualSlot(id: "morning", title: "Morning Prayer", hour: 7, minute: 0),
            RitualSlot(id: "midday", title: "Midday Prayer", hour: 12, minute: 30),
            RitualSlot(id: "evening", title: "Evening Prayer", hour: 20, minute: 0)
        ],
        widgetKinds: FaithWidgetKinds(
            daily: "SelahDailyVerse",
            streak: "SelahPrayerStreak",
            countdown: "SelahNextPrayerLock"
        ),
        contentSalt: "selah.web.kjv"
    )

    static let noorLock = FaithBrandConfig(
        tradition: .muslim,
        appName: "NoorLock",
        tagline: "Guard the salah. Soften the scroll.",
        bundleIdentifier: "com.faithapps.noorlock",
        widgetBundleIdentifier: "com.faithapps.noorlock.widgets",
        appGroupID: "group.com.faithapps.noorlock",
        weeklyProductID: "com.faithapps.noorlock.weekly",
        annualProductID: "com.faithapps.noorlock.annual",
        subscriptionGroupName: "NoorLock Premium",
        theme: .noorLock,
        copy: .noorLock,
        iconography: .noorLock,
        lockPolicy: .ritualWindowsAndDailyCheckIn,
        defaultRitualSlots: [
            RitualSlot(id: "fajr", title: "Fajr", hour: 5, minute: 30),
            RitualSlot(id: "dhuhr", title: "Dhuhr", hour: 12, minute: 30),
            RitualSlot(id: "asr", title: "Asr", hour: 15, minute: 45),
            RitualSlot(id: "maghrib", title: "Maghrib", hour: 18, minute: 10),
            RitualSlot(id: "isha", title: "Isha", hour: 19, minute: 40)
        ],
        widgetKinds: FaithWidgetKinds(
            daily: "NoorLockDailyAyah",
            streak: "NoorLockPrayerStreak",
            countdown: "NoorLockNextSalah"
        ),
        contentSalt: "noorlock.ayah"
    )

    static let sankalp = FaithBrandConfig(
        tradition: .hindu,
        appName: "Sankalp",
        tagline: "Take the vow. Return to the mala.",
        bundleIdentifier: "com.faithapps.sankalp",
        widgetBundleIdentifier: "com.faithapps.sankalp.widgets",
        appGroupID: "group.com.faithapps.sankalp",
        weeklyProductID: "com.faithapps.sankalp.weekly",
        annualProductID: "com.faithapps.sankalp.annual",
        subscriptionGroupName: "Sankalp Premium",
        theme: .sankalp,
        copy: .sankalp,
        iconography: .sankalp,
        lockPolicy: .untilDailyCheckIn,
        defaultRitualSlots: [
            RitualSlot(id: "morning", title: "Morning Sandhya", hour: 6, minute: 0),
            RitualSlot(id: "evening", title: "Evening Sandhya", hour: 18, minute: 30)
        ],
        widgetKinds: FaithWidgetKinds(
            daily: "SankalpDailyShloka",
            streak: "SankalpSadhanaStreak",
            countdown: "SankalpNextSandhyaLock"
        ),
        contentSalt: "sankalp.gita"
    )
}
