#if canImport(WidgetKit) && canImport(SwiftUI)
import WidgetKit
import SwiftUI

public struct FaithWidgetEntry: TimelineEntry {
    public let date: Date
    public let snapshot: FaithSnapshot

    public init(date: Date, snapshot: FaithSnapshot) {
        self.date = date
        self.snapshot = snapshot
    }
}

public struct FaithTimelineProvider: TimelineProvider {
    public let brand: FaithBrandConfig

    public init(brand: FaithBrandConfig) {
        self.brand = brand
    }

    public func placeholder(in context: Context) -> FaithWidgetEntry {
        FaithWidgetEntry(date: Date(), snapshot: placeholderSnapshot)
    }

    public func getSnapshot(in context: Context, completion: @escaping (FaithWidgetEntry) -> Void) {
        completion(FaithWidgetEntry(date: Date(), snapshot: loadSnapshot()))
    }

    public func getTimeline(in context: Context, completion: @escaping (Timeline<FaithWidgetEntry>) -> Void) {
        let now = Date()
        let snapshot = loadSnapshot()
        let entry = FaithWidgetEntry(date: now, snapshot: snapshot)
        let refresh: Date
        if let next = snapshot.nextRitualDate, next > now {
            refresh = min(next, now.addingTimeInterval(15 * 60))
        } else {
            refresh = now.addingTimeInterval(15 * 60)
        }
        completion(Timeline(entries: [entry], policy: .after(refresh)))
    }

    private func loadSnapshot() -> FaithSnapshot {
        AppGroupStore.make(for: brand).loadSnapshot()
    }

    private var placeholderSnapshot: FaithSnapshot {
        FaithSnapshot(
            currentStreak: 3,
            longestStreak: 7,
            dailyCompleted: false,
            isLocked: true,
            nextRitualDate: Date().addingTimeInterval(3600),
            nextRitualTitle: brand.copy.nextRitualLabel,
            dailyTitle: brand.copy.dailyContentTitle,
            dailyBody: brand.tagline,
            dailyReference: brand.appName
        )
    }
}

public struct FaithWidgetConfigurationView: View {
    public var family: WidgetFamily
    public var brand: FaithBrandConfig
    public var entry: FaithWidgetEntry
    public var role: FaithWidgetRole

    public init(family: WidgetFamily, brand: FaithBrandConfig, entry: FaithWidgetEntry, role: FaithWidgetRole) {
        self.family = family
        self.brand = brand
        self.entry = entry
        self.role = role
    }

    public var body: some View {
        widgetContent
            .containerBackground(for: .widget) {
                FaithWidgetBackdrop(brand: brand)
            }
    }

    @ViewBuilder
    private var widgetContent: some View {
        let language = AppGroupStore.make(for: brand).language(for: brand)
        let localizedBrand = localizedBrand(for: language)
        let entryView = FaithWidgetEntryView(
            family: map(family),
            model: FaithWidgetEntryModel(date: entry.date, brand: localizedBrand, snapshot: localizedSnapshot(entry.snapshot, language: language), role: role)
        )
        .environment(\.locale, language.locale)
        .environment(\.layoutDirection, language.isRTL ? .rightToLeft : .leftToRight)
        switch family {
        case .systemSmall, .systemMedium, .systemLarge, .systemExtraLarge:
            entryView.faithGlass(cornerRadius: 22, tint: brand.theme.glassTint.color.opacity(0.28))
        default:
            entryView
        }
    }

    private func localizedBrand(for language: FaithLanguage) -> FaithBrandConfig {
        var localized = brand
        localized.copy = FaithL10n.copy(for: brand, language: language)
        localized.tagline = localized.copy.welcomeSubtitle
        return localized
    }

    private func localizedSnapshot(_ snapshot: FaithSnapshot, language: FaithLanguage) -> FaithSnapshot {
        var copy = snapshot
        let ui = FaithL10n.ui(language)
        if language.code != "en", !snapshot.dailyPassageID.isEmpty,
           let translated = FaithContentCatalog.translations[language.code]?[snapshot.dailyPassageID] {
            copy.dailyBody = translated
        }
        if copy.nextRitualTitle.isEmpty {
            copy.nextRitualTitle = FaithL10n.copy(for: brand, language: language).nextRitualLabel
        } else if let salah = SalahName.allCases.first(where: { $0.displayName == snapshot.nextRitualTitle || ui.salahName($0) == snapshot.nextRitualTitle }) {
            copy.nextRitualTitle = ui.salahName(salah)
        }
        copy.dailyTitle = FaithL10n.copy(for: brand, language: language).dailyContentTitle
        return copy
    }

    private func map(_ family: WidgetFamily) -> FaithWidgetFamily {
        switch family {
        case .accessoryCircular: return .accessoryCircular
        case .accessoryRectangular: return .accessoryRectangular
        case .accessoryInline: return .accessoryInline
        case .systemSmall: return .systemSmall
        case .systemMedium: return .systemMedium
        default: return .systemSmall
        }
    }
}
#endif
