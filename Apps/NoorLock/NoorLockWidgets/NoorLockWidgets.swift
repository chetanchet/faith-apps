import WidgetKit
import SwiftUI
import FaithCore

@main
struct NoorLockWidgets: WidgetBundle {
    var body: some Widget {
        NoorNextSalahWidget()
        NoorDailyAyahWidget()
        NoorPrayerStreakWidget()
    }
}

struct NoorNextSalahWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: FaithBrandConfig.noorLock.widgetKinds.countdown, provider: FaithTimelineProvider(brand: .noorLock)) { entry in
            NoorWidgetEntryView(entry: entry, role: .countdown)
        }
        .configurationDisplayName("Next Salah")
        .description("Countdown to the next salah.")
        .supportedFamilies([.systemSmall, .systemMedium, .accessoryCircular, .accessoryRectangular, .accessoryInline])
    }
}

struct NoorDailyAyahWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: FaithBrandConfig.noorLock.widgetKinds.daily, provider: FaithTimelineProvider(brand: .noorLock)) { entry in
            NoorWidgetEntryView(entry: entry, role: .daily)
        }
        .configurationDisplayName("Daily Ayah")
        .description("Today's ayah or dhikr from NoorLock.")
        .supportedFamilies([.systemSmall, .systemMedium, .accessoryCircular, .accessoryRectangular, .accessoryInline])
    }
}

struct NoorPrayerStreakWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: FaithBrandConfig.noorLock.widgetKinds.streak, provider: FaithTimelineProvider(brand: .noorLock)) { entry in
            NoorWidgetEntryView(entry: entry, role: .streak)
        }
        .configurationDisplayName("Prayer Streak")
        .description("Your current NoorLock prayer streak.")
        .supportedFamilies([.systemSmall, .systemMedium, .accessoryCircular, .accessoryRectangular, .accessoryInline])
    }
}

private struct NoorWidgetEntryView: View {
    var entry: FaithWidgetEntry
    var role: FaithWidgetRole
    @Environment(\.widgetFamily) private var family

    var body: some View {
        FaithWidgetConfigurationView(family: family, brand: .noorLock, entry: entry, role: role)
    }
}
