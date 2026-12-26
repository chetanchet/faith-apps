#if canImport(SwiftUI)
import SwiftUI

public struct FaithWidgetEntryModel: Sendable {
    public var date: Date
    public var brand: FaithBrandConfig
    public var snapshot: FaithSnapshot
    public var role: FaithWidgetRole

    public init(date: Date, brand: FaithBrandConfig, snapshot: FaithSnapshot, role: FaithWidgetRole) {
        self.date = date
        self.brand = brand
        self.snapshot = snapshot
        self.role = role
    }
}

public struct FaithWidgetEntryView: View {
    public var family: FaithWidgetFamily
    public var model: FaithWidgetEntryModel

    public init(family: FaithWidgetFamily, model: FaithWidgetEntryModel) {
        self.family = family
        self.model = model
    }

    public var body: some View {
        let theme = model.brand.theme
        Group {
            switch family {
            case .accessoryInline:
                Text(inlineText)
            case .accessoryCircular:
                circular
            case .accessoryRectangular:
                rectangular
            case .systemSmall:
                small
            case .systemMedium:
                medium
            }
        }
        .foregroundStyle(theme.primary.color)
    }

    private var inlineText: String {
        switch model.role {
        case .daily:
            return model.snapshot.dailyReference.isEmpty ? model.brand.copy.dailyContentTitle : model.snapshot.dailyReference
        case .streak:
            return "\(model.brand.copy.streakLabel) \(model.snapshot.currentStreak)"
        case .countdown:
            return countdownText
        }
    }

    private var circular: some View {
        ZStack {
            FaithAccessoryBackground()
            VStack(spacing: 2) {
                Image(systemName: symbol)
                    .font(.caption)
                Text(circularValue)
                    .font(.headline)
                    .minimumScaleFactor(0.6)
            }
        }
    }

    private var rectangular: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title)
                .font(.caption.weight(.semibold))
            Text(bodyText)
                .font(.caption2)
                .lineLimit(2)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var small: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: symbol)
                Text(title)
                    .font(.caption.weight(.semibold))
                Spacer()
            }
            .foregroundStyle(model.brand.theme.accent.color)
            Text(bodyText)
                .font(.subheadline)
                .lineLimit(4)
            Spacer(minLength: 0)
            Text(footer)
                .font(.caption2)
                .foregroundStyle(model.brand.theme.textSecondary.color)
        }
        .padding(12)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }

    private var medium: some View {
        HStack(alignment: .top, spacing: 12) {
            VStack(alignment: .leading, spacing: 8) {
                Text(title)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(model.brand.theme.accent.color)
                Text(bodyText)
                    .font(.body)
                    .lineLimit(4)
                Spacer(minLength: 0)
                Text(footer)
                    .font(.caption)
                    .foregroundStyle(model.brand.theme.textSecondary.color)
            }
            Spacer()
            VStack(alignment: .trailing, spacing: 8) {
                Text("\(model.snapshot.currentStreak)")
                    .font(.largeTitle.weight(.semibold))
                Text(model.brand.copy.streakLabel)
                    .font(.caption2)
                Image(systemName: model.snapshot.isLocked ? "lock.fill" : "lock.open.fill")
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }

    private var title: String {
        switch model.role {
        case .daily: return model.brand.copy.dailyContentTitle
        case .streak: return model.brand.copy.streakLabel
        case .countdown: return model.snapshot.nextRitualTitle.isEmpty ? model.brand.copy.nextRitualLabel : model.snapshot.nextRitualTitle
        }
    }

    private var bodyText: String {
        switch model.role {
        case .daily:
            return model.snapshot.dailyBody.isEmpty ? model.brand.tagline : model.snapshot.dailyBody
        case .streak:
            let ui = FaithL10n.ui(AppGroupStore.make(for: model.brand).language(for: model.brand))
            return model.snapshot.dailyCompleted ? ui.checkedInToday : ui.checkInKeepStreak
        case .countdown:
            return countdownText
        }
    }

    private var footer: String {
        if model.snapshot.isLocked {
            return model.brand.copy.lockedBanner
        }
        return model.snapshot.dailyReference
    }

    private var circularValue: String {
        switch model.role {
        case .daily: return "✦"
        case .streak: return "\(model.snapshot.currentStreak)"
        case .countdown: return shortCountdown
        }
    }

    private var symbol: String {
        switch model.role {
        case .daily: return model.brand.iconography.dailySymbol
        case .streak: return model.brand.iconography.streakSymbol
        case .countdown: return model.brand.iconography.ritualSymbol
        }
    }

    private var countdownText: String {
        guard let date = model.snapshot.nextRitualDate else { return model.brand.copy.nextRitualLabel }
        let remaining = max(0, date.timeIntervalSince(model.date))
        return "\(model.snapshot.nextRitualTitle) in \(CountdownFormat.string(remaining))"
    }

    private var shortCountdown: String {
        guard let date = model.snapshot.nextRitualDate else { return "--" }
        let remaining = max(0, date.timeIntervalSince(model.date))
        let minutes = Int(remaining) / 60
        if minutes >= 60 {
            return "\(minutes / 60)h"
        }
        return "\(minutes)m"
    }
}

public enum CountdownFormat {
    public static func string(_ interval: TimeInterval) -> String {
        let total = Int(interval)
        let hours = total / 3600
        let minutes = (total % 3600) / 60
        if hours > 0 { return "\(hours)h \(minutes)m" }
        return "\(minutes)m"
    }
}

private struct FaithAccessoryBackground: View {
    var body: some View {
        Circle().fill(.clear)
    }
}

public struct FaithWidgetBackdrop: View {
    public var brand: FaithBrandConfig

    public init(brand: FaithBrandConfig) {
        self.brand = brand
    }

    public var body: some View {
        ZStack {
            brand.theme.background.color
            RadialGradient(
                colors: [brand.theme.ambientGlow.color.opacity(0.46), .clear],
                center: .topTrailing,
                startRadius: 4,
                endRadius: 180
            )
        }
    }
}
#endif
