import WidgetKit
import SwiftUI
import FaithCore

@main
struct SelahWidgets: WidgetBundle {
    var body: some Widget {
        SelahDailyVerseWidget()
        SelahPrayerStreakWidget()
        SelahNextPrayerLockWidget()
    }
}

struct SelahDailyVerseWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: FaithBrandConfig.selah.widgetKinds.daily, provider: FaithTimelineProvider(brand: .selah)) { entry in
            SelahWidgetEntryView(entry: entry, role: .daily)
        }
        .configurationDisplayName("Daily Verse")
        .description("Today's Bible verse from Selah.")
        .supportedFamilies([.systemSmall, .systemMedium, .accessoryCircular, .accessoryRectangular, .accessoryInline])
    }
}

struct SelahPrayerStreakWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: FaithBrandConfig.selah.widgetKinds.streak, provider: FaithTimelineProvider(brand: .selah)) { entry in
            SelahWidgetEntryView(entry: entry, role: .streak)
        }
        .configurationDisplayName("Prayer Streak")
        .description("Your current Selah prayer streak.")
        .supportedFamilies([.systemSmall, .systemMedium, .accessoryCircular, .accessoryRectangular, .accessoryInline])
    }
}

struct SelahNextPrayerLockWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: FaithBrandConfig.selah.widgetKinds.countdown, provider: FaithTimelineProvider(brand: .selah)) { entry in
            SelahWidgetEntryView(entry: entry, role: .countdown)
        }
        .configurationDisplayName("Next Prayer Lock")
        .description("Countdown to the next Selah prayer.")
        .supportedFamilies([.systemSmall, .systemMedium, .accessoryCircular, .accessoryRectangular, .accessoryInline])
    }
}

private struct SelahWidgetEntryView: View {
    var entry: FaithWidgetEntry
    var role: FaithWidgetRole
    @Environment(\.widgetFamily) private var family

    var body: some View {
        FaithWidgetConfigurationView(family: family, brand: .selah, entry: entry, role: role)
    }
}
