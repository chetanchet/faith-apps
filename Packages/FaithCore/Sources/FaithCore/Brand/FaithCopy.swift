import Foundation

public struct FaithCopy: Hashable, Sendable {
    public var welcomeTitle: String
    public var welcomeSubtitle: String
    public var screenTimeHookTitle: String
    public var screenTimeHookBody: String
    public var selectAppsTitle: String
    public var selectAppsBody: String
    public var scheduleTitle: String
    public var scheduleBody: String
    public var streakTitle: String
    public var streakBody: String
    public var paywallTitle: String
    public var paywallSubtitle: String
    public var checkInTitle: String
    public var checkInAction: String
    public var checkInComplete: String
    public var lockedBanner: String
    public var unlockedBanner: String
    public var dailyContentTitle: String
    public var streakLabel: String
    public var nextRitualLabel: String
    public var libraryTitle: String
    public var journalTitle: String
    public var insightsTitle: String
    public var settingsTitle: String
    public var premiumRequired: String

    public init(
        welcomeTitle: String,
        welcomeSubtitle: String,
        screenTimeHookTitle: String,
        screenTimeHookBody: String,
        selectAppsTitle: String,
        selectAppsBody: String,
        scheduleTitle: String,
        scheduleBody: String,
        streakTitle: String,
        streakBody: String,
        paywallTitle: String,
        paywallSubtitle: String,
        checkInTitle: String,
        checkInAction: String,
        checkInComplete: String,
        lockedBanner: String,
        unlockedBanner: String,
        dailyContentTitle: String,
        streakLabel: String,
        nextRitualLabel: String,
        libraryTitle: String,
        journalTitle: String,
        insightsTitle: String,
        settingsTitle: String,
        premiumRequired: String
    ) {
        self.welcomeTitle = welcomeTitle
        self.welcomeSubtitle = welcomeSubtitle
        self.screenTimeHookTitle = screenTimeHookTitle
        self.screenTimeHookBody = screenTimeHookBody
        self.selectAppsTitle = selectAppsTitle
        self.selectAppsBody = selectAppsBody
        self.scheduleTitle = scheduleTitle
        self.scheduleBody = scheduleBody
        self.streakTitle = streakTitle
        self.streakBody = streakBody
        self.paywallTitle = paywallTitle
        self.paywallSubtitle = paywallSubtitle
        self.checkInTitle = checkInTitle
        self.checkInAction = checkInAction
        self.checkInComplete = checkInComplete
        self.lockedBanner = lockedBanner
        self.unlockedBanner = unlockedBanner
        self.dailyContentTitle = dailyContentTitle
        self.streakLabel = streakLabel
        self.nextRitualLabel = nextRitualLabel
        self.libraryTitle = libraryTitle
        self.journalTitle = journalTitle
        self.insightsTitle = insightsTitle
        self.settingsTitle = settingsTitle
        self.premiumRequired = premiumRequired
    }
}

public extension FaithCopy {
    static let selah = FaithCopy(
        welcomeTitle: "Selah",
        welcomeSubtitle: "Pause. Pray. Then pick up the phone.",
        screenTimeHookTitle: "Your attention is a sanctuary",
        screenTimeHookBody: "Selah gently locks distracting apps until you complete a short daily prayer and Bible check-in. The pause is the point.",
        selectAppsTitle: "Choose what to set aside",
        selectAppsBody: "Pick the apps that pull you away from prayer. They stay locked until today's devotion is complete.",
        scheduleTitle: "Set your prayer rhythm",
        scheduleBody: "Morning, midday, and evening reminders keep a quiet cadence through the day.",
        streakTitle: "Keep a faithful streak",
        streakBody: "Show up for a short prayer each day. The heatmap fills as you return.",
        paywallTitle: "Walk with Selah Premium",
        paywallSubtitle: "Unlock app blocking, widgets, the full verse library, and streak insights.",
        checkInTitle: "Today's devotion",
        checkInAction: "Complete prayer check-in",
        checkInComplete: "Devotion complete. Your apps are open.",
        lockedBanner: "Apps are locked until today's prayer.",
        unlockedBanner: "Today's prayer is complete.",
        dailyContentTitle: "Daily Verse",
        streakLabel: "Prayer Streak",
        nextRitualLabel: "Next Prayer",
        libraryTitle: "Scripture",
        journalTitle: "Intentions",
        insightsTitle: "Faithfulness",
        settingsTitle: "Settings",
        premiumRequired: "Selah Premium keeps the lock, widgets, and full library available."
    )

    static let noorLock = FaithCopy(
        welcomeTitle: "NoorLock",
        welcomeSubtitle: "Guard the salah. Soften the scroll.",
        screenTimeHookTitle: "Protect the prayer windows",
        screenTimeHookBody: "NoorLock calculates the five daily salah times and can lock distracting apps during prayer windows or until today's salah and dhikr check-in is complete.",
        selectAppsTitle: "Choose apps to pause",
        selectAppsBody: "Select the apps that interrupt salah. They stay shielded until you complete today's prayer check-in.",
        scheduleTitle: "Confirm your salah settings",
        scheduleBody: "Set location, calculation method, and Asr madhhab so countdowns stay accurate.",
        streakTitle: "Keep the five",
        streakBody: "Mark each salah and a short dhikr. Your streak grows one sincere day at a time.",
        paywallTitle: "Continue with NoorLock Premium",
        paywallSubtitle: "Unlock salah-window blocking, widgets, tasbih history, and streak insights.",
        checkInTitle: "Today's salah & dhikr",
        checkInAction: "Complete prayer check-in",
        checkInComplete: "Check-in complete. Your apps are open.",
        lockedBanner: "Apps are locked for salah or today's check-in.",
        unlockedBanner: "Today's prayer check-in is complete.",
        dailyContentTitle: "Daily Ayah",
        streakLabel: "Prayer Streak",
        nextRitualLabel: "Next Salah",
        libraryTitle: "Quran & Dua",
        journalTitle: "Dhikr",
        insightsTitle: "Steadfastness",
        settingsTitle: "Settings",
        premiumRequired: "NoorLock Premium keeps salah locks, widgets, and the full library available."
    )

    static let sankalp = FaithCopy(
        welcomeTitle: "Sankalp",
        welcomeSubtitle: "Take the vow. Return to the mala.",
        screenTimeHookTitle: "Protect your sadhana",
        screenTimeHookBody: "Sankalp locks distracting apps until you complete today's mantra chant or reflection. The phone waits; the practice comes first.",
        selectAppsTitle: "Choose what to set aside",
        selectAppsBody: "Pick the apps that scatter attention. They stay locked until today's japa or reflection is complete.",
        scheduleTitle: "Set Sandhya times",
        scheduleBody: "Morning and evening Sandhya anchors keep the day bookended by practice.",
        streakTitle: "Keep the sankalp",
        streakBody: "A short daily practice is enough. The heatmap records every return.",
        paywallTitle: "Deepen with Sankalp Premium",
        paywallSubtitle: "Unlock app blocking, widgets, the full shloka library, and sadhana insights.",
        checkInTitle: "Today's sadhana",
        checkInAction: "Complete mantra check-in",
        checkInComplete: "Sadhana complete. Your apps are open.",
        lockedBanner: "Apps are locked until today's practice.",
        unlockedBanner: "Today's sadhana is complete.",
        dailyContentTitle: "Daily Shloka",
        streakLabel: "Sadhana Streak",
        nextRitualLabel: "Next Sandhya",
        libraryTitle: "Shlokas & Mantras",
        journalTitle: "Sankalp",
        insightsTitle: "Sadhana",
        settingsTitle: "Settings",
        premiumRequired: "Sankalp Premium keeps the lock, widgets, and full library available."
    )

    var allValues: [String] {
        [
            welcomeTitle, welcomeSubtitle, screenTimeHookTitle, screenTimeHookBody,
            selectAppsTitle, selectAppsBody, scheduleTitle, scheduleBody, streakTitle, streakBody,
            paywallTitle, paywallSubtitle, checkInTitle, checkInAction, checkInComplete,
            lockedBanner, unlockedBanner, dailyContentTitle, streakLabel, nextRitualLabel,
            libraryTitle, journalTitle, insightsTitle, settingsTitle, premiumRequired
        ]
    }
}
