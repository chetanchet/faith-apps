import WidgetKit
import SwiftUI
import FaithCore

@main
struct SankalpWidgets: WidgetBundle {
    var body: some Widget {
        SankalpDailyShlokaWidget()
        SankalpSadhanaStreakWidget()
        SankalpNextSandhyaLockWidget()
    }
}

struct SankalpDailyShlokaWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: FaithBrandConfig.sankalp.widgetKinds.daily, provider: FaithTimelineProvider(brand: .sankalp)) { entry in
            SankalpWidgetEntryView(entry: entry, role: .daily)
        }
        .configurationDisplayName("Daily Shloka")
        .description("Today's shloka or mantra from Sankalp.")
        .supportedFamilies([.systemSmall, .systemMedium, .accessoryCircular, .accessoryRectangular, .accessoryInline])
    }
}

struct SankalpSadhanaStreakWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: FaithBrandConfig.sankalp.widgetKinds.streak, provider: FaithTimelineProvider(brand: .sankalp)) { entry in
            SankalpWidgetEntryView(entry: entry, role: .streak)
        }
        .configurationDisplayName("Sadhana Streak")
        .description("Your current Sankalp sadhana streak.")
        .supportedFamilies([.systemSmall, .systemMedium, .accessoryCircular, .accessoryRectangular, .accessoryInline])
    }
}

struct SankalpNextSandhyaLockWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: FaithBrandConfig.sankalp.widgetKinds.countdown, provider: FaithTimelineProvider(brand: .sankalp)) { entry in
            SankalpWidgetEntryView(entry: entry, role: .countdown)
        }
        .configurationDisplayName("Next Sandhya Lock")
        .description("Countdown to the next Sandhya.")
        .supportedFamilies([.systemSmall, .systemMedium, .accessoryCircular, .accessoryRectangular, .accessoryInline])
    }
}

private struct SankalpWidgetEntryView: View {
    var entry: FaithWidgetEntry
    var role: FaithWidgetRole
    @Environment(\.widgetFamily) private var family

    var body: some View {
        FaithWidgetConfigurationView(family: family, brand: .sankalp, entry: entry, role: role)
    }
}
