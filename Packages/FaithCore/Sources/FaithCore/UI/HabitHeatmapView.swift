#if canImport(SwiftUI)
import SwiftUI

public struct HabitHeatmapView: View {
    @Environment(\.faithTheme) private var theme
    @Environment(\.faithUI) private var ui
    public var days: [HeatmapDay]
    public var columns: Int

    public init(days: [HeatmapDay], columns: Int = 7) {
        self.days = days
        self.columns = columns
    }

    public var body: some View {
        let rows = stride(from: 0, to: days.count, by: columns).map { start in
            Array(days[start..<min(start + columns, days.count)])
        }
        VStack(alignment: .leading, spacing: 6) {
            ForEach(Array(rows.enumerated()), id: \.offset) { _, row in
                HStack(spacing: 6) {
                    ForEach(row) { day in
                        RoundedRectangle(cornerRadius: 3, style: .continuous)
                            .fill(color(for: day))
                            .frame(width: 14, height: 14)
                            .accessibilityLabel(day.completed ? "\(ui.completedDay) \(day.stamp)" : "\(ui.missedDay) \(day.stamp)")
                    }
                }
            }
        }
    }

    private func color(for day: HeatmapDay) -> Color {
        if day.date > Date() { return theme.heatmapEmpty.color.opacity(0.35) }
        switch day.intensity {
        case 3: return theme.heatmapHigh.color
        case 2: return theme.heatmapMid.color
        case 1: return theme.heatmapLow.color
        default: return day.completed ? theme.heatmapMid.color : theme.heatmapEmpty.color
        }
    }
}

public struct InsightsHeatmapCard: View {
    @Environment(\.faithTheme) private var theme
    @Environment(\.faithUI) private var ui
    public var days: [HeatmapDay]
    public var summary: StreakSummary

    public init(days: [HeatmapDay], summary: StreakSummary) {
        self.days = days
        self.summary = summary
    }

    public var body: some View {
        FaithCard {
            VStack(alignment: .leading, spacing: 14) {
                Text(ui.heatmapTitle)
                    .font(.headline)
                    .foregroundStyle(theme.primary.color)
                HabitHeatmapView(days: days)
                HStack {
                    metric(ui.current, "\(summary.current)")
                    metric(ui.longest, "\(summary.longest)")
                    metric(ui.total, "\(summary.totalDays)")
                }
            }
        }
    }

    private func metric(_ label: String, _ value: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(value)
                .font(.title3.weight(.semibold))
                .foregroundStyle(theme.primary.color)
            Text(label)
                .font(.caption)
                .foregroundStyle(theme.textSecondary.color)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
#endif
