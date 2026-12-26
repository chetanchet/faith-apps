import Foundation

public enum FaithL10n {
    public static func ui(_ language: FaithLanguage) -> FaithUIStrings {
        FaithUICatalog.strings(for: language.code)
    }

    public static func ui(_ code: String) -> FaithUIStrings {
        FaithUICatalog.strings(for: code)
    }

    public static func copy(for brand: FaithBrandConfig, language: FaithLanguage) -> FaithCopy {
        FaithCopyCatalog.copy(tradition: brand.tradition, language: language.code)
    }

    public static func tagline(for brand: FaithBrandConfig, language: FaithLanguage) -> String {
        copy(for: brand, language: language).welcomeSubtitle
    }

    public static func ritualTitle(_ slot: RitualSlot, language: FaithLanguage, tradition: FaithTradition? = nil) -> String {
        let ui = FaithUICatalog.strings(for: language.code)
        if tradition == .hindu {
            if slot.id == "morning" { return ui.morningSandhya }
            if slot.id == "evening" { return ui.eveningSandhya }
        }
        return ui.ritualTitle(for: slot.id) ?? slot.title
    }

    public static func localize(_ passage: SacredPassage, language: FaithLanguage, bibleTranslation: String = "WEB") -> SacredPassage {
        var copy = passage
        copy.translation = FaithContentCatalog.translation(for: passage, language: language.code, bibleTranslation: bibleTranslation)
        if language.code != "en", let title = FaithContentCatalog.title(for: passage.id, language: language.code) {
            copy.title = title
            copy.reference = title
        }
        return copy
    }

    public static func localize(_ prayer: GuidedPrayer, language: FaithLanguage) -> GuidedPrayer {
        FaithContentCatalog.prayer(prayer, language: language.code)
    }

    public static func lockReason(
        policy: LockPolicy,
        dailyCompleted: Bool,
        windowActive: Bool,
        nextRitualTitle: String,
        language: FaithLanguage
    ) -> String {
        let ui = ui(language)
        if policy == .ritualWindowsAndDailyCheckIn && windowActive {
            if nextRitualTitle.isEmpty { return ui.ritualWindow }
            return "\(nextRitualTitle) \(ui.windowSuffix)"
        }
        if !dailyCompleted {
            return ui.dailyCheckIn
        }
        return ""
    }
}

public struct FaithUIStrings: Hashable, Sendable {
    public var today: String
    public var begin: String
    public var protectAttention: String
    public var noAppsSelected: String
    public var chooseApps: String
    public var skipForNow: String
    public var continueAction: String
    public var saveRhythm: String
    public var committed: String
    public var daySingular: String
    public var dayPlural: String
    public var longest: String
    public var doneToday: String
    public var openToday: String
    public var checkedInToday: String
    public var checkInKeepStreak: String
    public var heatmapTitle: String
    public var current: String
    public var total: String
    public var guidedPrayers: String
    public var verseLibrary: String
    public var searchVerses: String
    public var newIntention: String
    public var intentionPlaceholder: String
    public var prayerNotePlaceholder: String
    public var saveIntention: String
    public var prayerJournal: String
    public var noIntentions: String
    public var noIntentionsMessage: String
    public var fivePrayers: String
    public var todaysSalahMarks: String
    public var salahMarksFormat: String
    public var reset: String
    public var nextDhikr: String
    public var ofCount: String
    public var tasbih: String
    public var resetMala: String
    public var nextMantra: String
    public var japamala: String
    public var gita: String
    public var mantras: String
    public var ayahs: String
    public var duas: String
    public var dhikr: String
    public var todaysSankalp: String
    public var sankalpPlaceholder: String
    public var sealSankalp: String
    public var insights: String
    public var pastSankalps: String
    public var noSankalp: String
    public var noSankalpMessage: String
    public var protection: String
    public var lockedApps: String
    public var editLockedApps: String
    public var lockDuringWindows: String
    public var status: String
    public var locked: String
    public var open: String
    public var bible: String
    public var translation: String
    public var language: String
    public var languageFooter: String
    public var salahCalculation: String
    public var locationName: String
    public var method: String
    public var asr: String
    public var latitude: String
    public var longitude: String
    public var premium: String
    public var entitlement: String
    public var free: String
    public var managePremium: String
    public var upgrade: String
    public var restorePurchases: String
    public var about: String
    public var app: String
    public var appGroup: String
    public var screenTimeNote: String
    public var benefitLock: String
    public var benefitWidgets: String
    public var benefitLibrary: String
    public var benefitRestore: String
    public var processing: String
    public var startTrial: String
    public var continueLimited: String
    public var paymentDisclaimer: String
    public var bestValue: String
    public var noSubscription: String
    public var weekly: String
    public var annual: String
    public var perWeek: String
    public var perYear: String
    public var trial3: String
    public var trial7: String
    public var appsToLock: String
    public var done: String
    public var mockPickerNote: String
    public var minutePrayerFormat: String
    public var tabSalah: String
    public var tabTasbih: String
    public var tabMala: String
    public var ritualWindow: String
    public var dailyCheckIn: String
    public var windowSuffix: String
    public var screenTimeRequired: String
    public var selectAtLeastOne: String
    public var familyControlsUnavailable: String
    public var planUnavailable: String
    public var purchaseCancelled: String
    public var purchasePending: String
    public var purchaseUnverified: String
    public var morningPrayer: String
    public var middayPrayer: String
    public var eveningPrayer: String
    public var morningSandhya: String
    public var eveningSandhya: String
    public var fajr: String
    public var sunrise: String
    public var dhuhr: String
    public var asrName: String
    public var maghrib: String
    public var isha: String
    public var mwl: String
    public var isna: String
    public var egypt: String
    public var makkah: String
    public var karachi: String
    public var tehran: String
    public var shafi: String
    public var hanafi: String
    public var completedDay: String
    public var missedDay: String
    public var sandhya: String
    public var holdToUnlock: String
    public var holdToUnlockHint: String
    public var unlocking: String
    public var unlockedBloom: String
    public var dayStreakMicro: String
    public var lockScreenPreview: String
    public var lockScreenPreviewSubtitle: String
    public var medallionsTitle: String
    public var medallion7: String
    public var medallion30: String
    public var medallion108: String
    public var medallionLocked: String
    public var medallionUnlocked: String
    public var moreToday: String
    public var swipeHint: String
    public var milestonePulse: String

    public func days(_ count: Int) -> String {
        "\(count) \(count == 1 ? daySingular : dayPlural)"
    }

    public func ritualTitle(for id: String) -> String? {
        switch id {
        case "morning": return morningPrayer
        case "midday": return middayPrayer
        case "evening": return eveningPrayer
        case "fajr": return fajr
        case "dhuhr": return dhuhr
        case "asr": return asrName
        case "maghrib": return maghrib
        case "isha": return isha
        default: return nil
        }
    }

    public func salahName(_ name: SalahName) -> String {
        switch name {
        case .fajr: return fajr
        case .sunrise: return sunrise
        case .dhuhr: return dhuhr
        case .asr: return asrName
        case .maghrib: return maghrib
        case .isha: return isha
        }
    }

    public func methodName(_ method: SalahCalculationMethod) -> String {
        switch method {
        case .mwl: return mwl
        case .isna: return isna
        case .egypt: return egypt
        case .makkah: return makkah
        case .karachi: return karachi
        case .tehran: return tehran
        }
    }

    public func madhhabName(_ madhhab: AsrMadhhab) -> String {
        switch madhhab {
        case .shafi: return shafi
        case .hanafi: return hanafi
        }
    }

    public var allValues: [String] {
        [
            today, begin, protectAttention, noAppsSelected, chooseApps, skipForNow, continueAction,
            saveRhythm, committed, daySingular, dayPlural, longest, doneToday, openToday,
            checkedInToday, checkInKeepStreak, heatmapTitle, current, total, guidedPrayers,
            verseLibrary, searchVerses, newIntention, intentionPlaceholder, prayerNotePlaceholder,
            saveIntention, prayerJournal, noIntentions, noIntentionsMessage, fivePrayers,
            todaysSalahMarks, salahMarksFormat, reset, nextDhikr, ofCount, tasbih, resetMala,
            nextMantra, japamala, gita, mantras, ayahs, duas, dhikr, todaysSankalp,
            sankalpPlaceholder, sealSankalp, insights, pastSankalps, noSankalp, noSankalpMessage,
            protection, lockedApps, editLockedApps, lockDuringWindows, status, locked, open,
            bible, translation, language, languageFooter, salahCalculation, locationName, method,
            asr, latitude, longitude, premium, entitlement, free, managePremium, upgrade,
            restorePurchases, about, app, appGroup, screenTimeNote, benefitLock, benefitWidgets,
            benefitLibrary, benefitRestore, processing, startTrial, continueLimited,
            paymentDisclaimer, bestValue, noSubscription, weekly, annual, perWeek, perYear,
            trial3, trial7, appsToLock, done, mockPickerNote, minutePrayerFormat, tabSalah,
            tabTasbih, tabMala, ritualWindow, dailyCheckIn, windowSuffix, screenTimeRequired,
            selectAtLeastOne, familyControlsUnavailable, planUnavailable, purchaseCancelled,
            purchasePending, purchaseUnverified, morningPrayer, middayPrayer, eveningPrayer,
            morningSandhya, eveningSandhya, fajr, sunrise, dhuhr, asrName, maghrib, isha,
            mwl, isna, egypt, makkah, karachi, tehran, shafi, hanafi, completedDay, missedDay, sandhya,
            holdToUnlock, holdToUnlockHint, unlocking, unlockedBloom, dayStreakMicro, lockScreenPreview,
            lockScreenPreviewSubtitle, medallionsTitle, medallion7, medallion30, medallion108, medallionLocked,
            medallionUnlocked, moreToday, swipeHint, milestonePulse
        ]
    }
}
