#if canImport(SwiftUI)
import SwiftUI
#if canImport(Combine)
import Combine
#endif
#if os(iOS) && canImport(FamilyControls)
import FamilyControls
#endif

@MainActor
public final class FaithObservableSession: ObservableObject {
    public let brand: FaithBrandConfig
    public let controller: FaithSessionController
    public let store: AppGroupStore

    @Published public var snapshot: FaithSnapshot
    @Published public var selection: AppSelection
    @Published public var ritualSlots: [RitualSlot]
    @Published public var settings: FaithSettings
    @Published public var journal: [JournalEntry]
    @Published public var tracker: DailyTrackerState
    @Published public var counter: Int
    @Published public var onboardingCompleted: Bool
    @Published public var isPremium: Bool
    @Published public var subscriptionProducts: [SubscriptionProduct]
    @Published public var dailyPassage: SacredPassage?
    @Published public var entitlement: EntitlementState
    @Published public var language: FaithLanguage
    private var dailyLibrary: [SacredPassage]

    private let injectedSubscriptions: SubscriptionManaging?
    #if canImport(StoreKit) && canImport(Combine)
    public let storeKit: SubscriptionManager
    #endif

    public init(
        brand: FaithBrandConfig,
        store: AppGroupStore? = nil,
        blocker: AppBlockerService? = nil,
        subscriptions: SubscriptionManaging? = nil,
        dailyLibrary: [SacredPassage] = []
    ) {
        self.brand = brand
        let resolvedStore = store ?? AppGroupStore.make(for: brand)
        self.store = resolvedStore
        self.controller = FaithSessionController(brand: brand, store: resolvedStore, blocker: blocker)
        self.snapshot = resolvedStore.loadSnapshot()
        self.selection = resolvedStore.selectedApps()
        self.ritualSlots = resolvedStore.ritualSlots(default: brand.defaultRitualSlots)
        self.settings = resolvedStore.settings()
        self.journal = resolvedStore.journalEntries()
        self.tracker = resolvedStore.trackerState()
        self.counter = resolvedStore.counterValue()
        self.onboardingCompleted = resolvedStore.isOnboardingCompleted()
        self.isPremium = resolvedStore.isPremium()
        self.injectedSubscriptions = subscriptions
        #if canImport(StoreKit) && canImport(Combine)
        self.storeKit = SubscriptionManager(brand: brand)
        self.subscriptionProducts = MockSubscriptionManager(brand: brand).products
        self.entitlement = resolvedStore.isPremium() ? .subscribed : .free
        #else
        self.subscriptionProducts = MockSubscriptionManager(brand: brand).products
        self.entitlement = resolvedStore.isPremium() ? .subscribed : .free
        #endif
        self.dailyLibrary = dailyLibrary
        self.language = resolvedStore.language(for: brand)
        self.dailyPassage = DailyContentRotator.passage(from: dailyLibrary, salt: brand.contentSalt)
        refresh(library: dailyLibrary)
    }

    public var ui: FaithUIStrings { FaithL10n.ui(language) }
    public var copy: FaithCopy { FaithL10n.copy(for: brand, language: language) }

    public var localizedLockReason: String {
        guard snapshot.isLocked else { return "" }
        let windowActive = brand.lockPolicy == .ritualWindowsAndDailyCheckIn && snapshot.dailyCompleted
        return FaithL10n.lockReason(
            policy: brand.lockPolicy,
            dailyCompleted: snapshot.dailyCompleted,
            windowActive: windowActive || (brand.lockPolicy == .ritualWindowsAndDailyCheckIn && snapshot.lockReason.lowercased().contains("window")),
            nextRitualTitle: localizedNextRitualTitle,
            language: language
        )
    }

    public var localizedNextRitualTitle: String {
        if let slot = ritualSlots.first(where: { $0.title == snapshot.nextRitualTitle || $0.id == snapshot.nextRitualTitle }) {
            return FaithL10n.ritualTitle(slot, language: language)
        }
        if let salah = SalahName(rawValue: snapshot.nextRitualTitle.lowercased()) {
            return ui.salahName(salah)
        }
        if snapshot.nextRitualTitle.isEmpty { return copy.nextRitualLabel }
        return snapshot.nextRitualTitle
    }

    public func localized(_ passage: SacredPassage) -> SacredPassage {
        FaithL10n.localize(passage, language: language, bibleTranslation: settings.preferredBibleTranslation)
    }

    public func localized(_ prayer: GuidedPrayer) -> GuidedPrayer {
        FaithL10n.localize(prayer, language: language)
    }

    public func setLanguage(_ language: FaithLanguage) {
        store.setLanguage(language, for: brand)
        self.language = store.language(for: brand)
        settings = store.settings()
        refresh(library: dailyLibrary)
    }

    public var usesMockPicker: Bool {
        controller.blocker.usesMockPicker
    }

    public func refresh(library: [SacredPassage]) {
        if !library.isEmpty {
            dailyLibrary = library
        }
        language = store.language(for: brand)
        let raw = DailyContentRotator.passage(from: dailyLibrary, salt: brand.contentSalt)
        dailyPassage = raw.map { localized($0) }
        let next = resolvedNextRitual()
        controller.bootstrap(daily: dailyPassage, nextRitual: next)
        pull()
    }

    public func requestScreenTimeAuthorization() async {
        do {
            try await controller.blocker.requestAuthorization()
        } catch {
            FaithLog.error("Screen Time authorization: \(error.localizedDescription)")
        }
    }

    public func persistSelection() {
        do {
            try controller.saveSelection(selection)
            pull()
        } catch {
            FaithLog.error("Save selection: \(error.localizedDescription)")
        }
    }

    #if os(iOS) && canImport(FamilyControls)
    public func persistFamilySelection(_ familySelection: FamilyActivitySelection) {
        if let service = controller.blocker as? FamilyControlsAppBlockerService {
            service.persist(selection: familySelection)
            selection = service.currentSelection
        } else {
            let count = familySelection.applicationTokens.count + familySelection.categoryTokens.count
            selection = AppSelection(
                applicationIDs: (0..<count).map { "token-\($0)" },
                displayNames: (0..<count).map { "Selected item \($0 + 1)" },
                encodedSelection: try? JSONEncoder().encode(familySelection)
            )
        }
        persistSelection()
    }
    #endif

    public func updateRitualSlots(_ slots: [RitualSlot]) {
        ritualSlots = slots
        store.setRitualSlots(slots)
        refresh(library: dailyPassage.map { [$0] } ?? [])
    }

    public func updateSettings(_ settings: FaithSettings) {
        self.settings = settings
        store.setSettings(settings)
        controller.applyLockPolicy()
        pull()
    }

    public func completeCheckIn() {
        do {
            try controller.completeDailyCheckIn(daily: dailyPassage, nextRitual: resolvedNextRitual())
            FaithHaptics.success()
            pull()
        } catch {
            FaithLog.error("Check-in failed: \(error.localizedDescription)")
        }
    }

    public func addJournal(title: String, body: String, kind: String) {
        let entry = JournalEntry(title: title, body: body, kind: kind)
        journal.insert(entry, at: 0)
        store.setJournalEntries(journal)
    }

    public func toggleTracker(_ id: String) {
        var state = tracker
        state.toggle(id, today: DayStamp.string(from: Date()))
        tracker = state
        store.setTrackerState(state)
        FaithHaptics.tap()
    }

    public func incrementCounter(goal: Int? = nil) {
        counter += 1
        if let goal, counter > goal {
            counter = 1
        }
        store.setCounterValue(counter)
        if [33, 66, 99, 108].contains(counter) {
            FaithHaptics.milestone()
        } else {
            FaithHaptics.tap()
        }
        if let goal, counter == goal {
            FaithHaptics.success()
        }
    }

    public func resetCounter() {
        counter = 0
        store.setCounterValue(0)
    }

    public func completeOnboarding() {
        store.markOnboardingCompleted(true)
        onboardingCompleted = true
        controller.applyLockPolicy()
        pull()
    }

    public func loadProducts() async {
        if let injectedSubscriptions {
            await injectedSubscriptions.loadProducts()
            subscriptionProducts = injectedSubscriptions.products
            entitlement = injectedSubscriptions.entitlement
            isPremium = entitlement.isPremium
            return
        }
        #if canImport(StoreKit) && canImport(Combine)
        await storeKit.loadProducts()
        subscriptionProducts = storeKit.products
        entitlement = storeKit.entitlement
        isPremium = entitlement.isPremium || store.isPremium()
        store.setPremium(isPremium)
        #endif
    }

    public func purchase(_ plan: SubscriptionPlan) async throws {
        if let injectedSubscriptions {
            try await injectedSubscriptions.purchase(plan)
            entitlement = injectedSubscriptions.entitlement
        } else {
            #if canImport(StoreKit) && canImport(Combine)
            try await storeKit.purchase(plan)
            entitlement = storeKit.entitlement
            #else
            entitlement = .trial
            #endif
        }
        isPremium = entitlement.isPremium
        store.setPremium(isPremium)
        pull()
    }

    public func restorePurchases() async throws {
        if let injectedSubscriptions {
            try await injectedSubscriptions.restore()
            entitlement = injectedSubscriptions.entitlement
        } else {
            #if canImport(StoreKit) && canImport(Combine)
            try await storeKit.restore()
            entitlement = storeKit.entitlement
            #endif
        }
        isPremium = entitlement.isPremium
        store.setPremium(isPremium)
        pull()
    }

    public func heatmapDays() -> [HeatmapDay] {
        StreakEngine.heatmap(completions: Set(store.completionDays()))
    }

    public func streakSummary() -> StreakSummary {
        StreakEngine.summary(completions: Set(store.completionDays()))
    }

    private func resolvedNextRitual() -> NextRitual? {
        if brand.tradition == .muslim {
            let location = GeoLocation(
                latitude: settings.latitude,
                longitude: settings.longitude,
                timeZoneIdentifier: TimeZone.current.identifier
            )
            let method = SalahCalculationMethod(rawValue: settings.calculationMethod) ?? .mwl
            let madhhab = AsrMadhhab(rawValue: settings.asrMadhhab) ?? .shafi
            if let next = SalahCalculator.nextObligatory(after: Date(), location: location, method: method, madhhab: madhhab) {
                return NextRitual(title: ui.salahName(next.name), date: next.date, slotID: next.name.rawValue)
            }
        }
        if let slot = RitualScheduler.nextSlot(from: ritualSlots) {
            let ritual = ritualSlots.first(where: { $0.id == slot.slotID }) ?? RitualSlot(id: slot.slotID, title: slot.title, hour: 0, minute: 0)
            return NextRitual(title: FaithL10n.ritualTitle(ritual, language: language, tradition: brand.tradition), date: slot.date, slotID: slot.slotID)
        }
        return nil
    }

    private func pull() {
        snapshot = store.loadSnapshot()
        selection = store.selectedApps()
        ritualSlots = store.ritualSlots(default: brand.defaultRitualSlots)
        settings = store.settings()
        journal = store.journalEntries()
        tracker = store.trackerState()
        counter = store.counterValue()
        onboardingCompleted = store.isOnboardingCompleted()
        isPremium = store.isPremium() || entitlement.isPremium
        language = store.language(for: brand)
    }
}
#endif
