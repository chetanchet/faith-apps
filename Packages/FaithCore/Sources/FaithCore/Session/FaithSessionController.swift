import Foundation

/// Platform-agnostic session logic used by the apps, widgets, and unit tests.
public final class FaithSessionController: @unchecked Sendable {
    public let brand: FaithBrandConfig
    public let store: AppGroupStore
    public let blocker: AppBlockerService
    public var calendar: Calendar

    public init(
        brand: FaithBrandConfig,
        store: AppGroupStore? = nil,
        blocker: AppBlockerService? = nil,
        calendar: Calendar = .current
    ) {
        self.brand = brand
        self.store = store ?? AppGroupStore.make(for: brand)
        self.blocker = blocker ?? AppBlockerFactory.make()
        self.calendar = calendar
    }

    public func bootstrap(daily: SacredPassage?, nextRitual: NextRitual?) {
        refreshDayBoundary()
        publishSnapshot(daily: daily, nextRitual: nextRitual)
        applyLockPolicy()
    }

    public func refreshDayBoundary(now: Date = Date()) {
        let today = DayStamp.string(from: now, calendar: calendar)
        var tracker = store.trackerState()
        if tracker.dayStamp != today {
            tracker = DailyTrackerState(dayStamp: today, completedIDs: [], notes: "")
            store.setTrackerState(tracker)
        }
        let completions = Set(store.completionDays())
        let completedToday = completions.contains(today)
        store.updateSnapshot(reloadWidgets: false) { snapshot in
            snapshot.dailyCompleted = completedToday
            snapshot.lastCompletionDay = completions.sorted().last
            let summary = StreakEngine.summary(completions: completions, today: now, calendar: calendar)
            snapshot.currentStreak = summary.current
            snapshot.longestStreak = summary.longest
            snapshot.completionDays = Array(completions).sorted()
        }
    }

    public func completeDailyCheckIn(
        now: Date = Date(),
        daily: SacredPassage? = nil,
        nextRitual: NextRitual? = nil
    ) throws {
        var completions = Set(store.completionDays())
        let summary = StreakEngine.complete(day: now, completions: &completions, calendar: calendar)
        store.setCompletionDays(Array(completions))
        store.updateSnapshot(reloadWidgets: false) { snapshot in
            snapshot.dailyCompleted = true
            snapshot.lastCompletionDay = DayStamp.string(from: now, calendar: calendar)
            snapshot.currentStreak = summary.current
            snapshot.longestStreak = summary.longest
            snapshot.completionDays = Array(completions).sorted()
        }
        applyLockPolicy(now: now)
        publishSnapshot(daily: daily, nextRitual: nextRitual, now: now)
    }

    public func applyLockPolicy(now: Date = Date()) {
        let snapshot = store.loadSnapshot()
        let settings = store.settings()
        let slots = store.ritualSlots(default: brand.defaultRitualSlots)
        let windowActive: Bool
        if brand.lockPolicy == .ritualWindowsAndDailyCheckIn {
            if brand.tradition == .muslim {
                let location = GeoLocation(
                    latitude: settings.latitude,
                    longitude: settings.longitude,
                    timeZoneIdentifier: TimeZone.current.identifier
                )
                let method = SalahCalculationMethod(rawValue: settings.calculationMethod) ?? .mwl
                let madhhab = AsrMadhhab(rawValue: settings.asrMadhhab) ?? .shafi
                windowActive = SalahCalculator.isInsidePrayerWindow(
                    now: now,
                    location: location,
                    method: method,
                    madhhab: madhhab
                )
            } else {
                windowActive = RitualScheduler.isInsideWindow(slots: slots, now: now, calendar: calendar)
            }
        } else {
            windowActive = false
        }

        let shouldLock = LockCoordinator.shouldShield(
            policy: brand.lockPolicy,
            dailyCompleted: snapshot.dailyCompleted,
            now: now,
            windowActive: windowActive,
            lockDuringWindows: settings.lockDuringRitualWindows
        ) && !store.selectedApps().isEmpty

        do {
            if shouldLock {
                if blocker.authorizationStatus == .notDetermined {
                    // Authorization is requested from onboarding / settings.
                }
                if blocker.authorizationStatus == .approved {
                    try blocker.updateSelection(store.selectedApps())
                    try blocker.applyShield()
                }
            } else if blocker.isShieldActive {
                try blocker.clearShield()
            }
        } catch {
            FaithLog.error("Lock policy failed: \(error.localizedDescription)")
        }

        let nextTitle = snapshot.nextRitualTitle
        store.updateSnapshot { snap in
            snap.isLocked = shouldLock
            snap.selectedAppCount = store.selectedApps().count
            snap.lockReason = LockCoordinator.lockReason(
                policy: brand.lockPolicy,
                dailyCompleted: snap.dailyCompleted,
                windowActive: windowActive,
                nextRitualTitle: nextTitle
            )
        }
    }

    public func saveSelection(_ selection: AppSelection) throws {
        store.setSelectedApps(selection)
        if blocker.authorizationStatus == .approved {
            try blocker.updateSelection(selection)
        }
        applyLockPolicy()
    }

    public func publishSnapshot(
        daily: SacredPassage?,
        nextRitual: NextRitual?,
        now: Date = Date()
    ) {
        store.updateSnapshot { snapshot in
            if let daily {
                let language = store.language(for: brand)
                let localized = FaithL10n.localize(
                    daily,
                    language: language,
                    bibleTranslation: store.settings().preferredBibleTranslation
                )
                snapshot.dailyTitle = localized.title
                snapshot.dailyBody = localized.translation
                snapshot.dailyReference = localized.reference
                snapshot.dailyPassageID = daily.id
                snapshot.dailySecondary = localized.transliteration.isEmpty ? localized.original : localized.transliteration
            }
            if let nextRitual {
                snapshot.nextRitualDate = nextRitual.date
                snapshot.nextRitualTitle = nextRitual.title
            }
            snapshot.onboardingCompleted = store.isOnboardingCompleted()
            snapshot.isPremium = store.isPremium()
            snapshot.selectedAppCount = store.selectedApps().count
            _ = now
        }
    }
}
