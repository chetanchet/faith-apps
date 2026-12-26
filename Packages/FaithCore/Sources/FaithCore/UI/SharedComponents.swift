#if canImport(SwiftUI)
import SwiftUI

public struct FaithCard<Content: View>: View {
    @Environment(\.faithTheme) private var theme
    private let content: Content

    public init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    public var body: some View {
        content
            .padding(18)
            .frame(maxWidth: .infinity, alignment: .leading)
            .faithGlass(cornerRadius: CGFloat(theme.cardRadius), tint: theme.glassTint.color.opacity(0.18))
    }
}

public struct FaithPrimaryButton: View {
    @Environment(\.faithTheme) private var theme
    public var title: String
    public var symbol: String?
    public var action: () -> Void

    public init(_ title: String, symbol: String? = nil, action: @escaping () -> Void) {
        self.title = title
        self.symbol = symbol
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            label
        }
        .faithProminentGlassButton(tint: theme.accent.color)
    }

    private var label: some View {
        HStack(spacing: 8) {
            if let symbol {
                Image(systemName: symbol)
            }
            Text(title)
                .font(.headline)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 8)
    }
}

public struct FaithSecondaryButton: View {
    @Environment(\.faithTheme) private var theme
    public var title: String
    public var action: () -> Void

    public init(_ title: String, action: @escaping () -> Void) {
        self.title = title
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            Text(title)
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8)
        }
        .faithRegularGlassButton(tint: theme.glassTint.color)
    }
}

public struct LockStatusBanner: View {
    @Environment(\.faithTheme) private var theme
    @Environment(\.faithBrand) private var brand
    public var isLocked: Bool
    public var reason: String

    public init(isLocked: Bool, reason: String) {
        self.isLocked = isLocked
        self.reason = reason
    }

    public var body: some View {
        HStack(spacing: 12) {
            Image(systemName: isLocked ? brand.iconography.lockSymbol : "lock.open.fill")
                .font(.title3)
            VStack(alignment: .leading, spacing: 2) {
                Text(isLocked ? brand.copy.lockedBanner : brand.copy.unlockedBanner)
                    .font(.subheadline.weight(.semibold))
                if isLocked, !reason.isEmpty {
                    Text(reason)
                        .font(.caption)
                        .opacity(0.85)
                }
            }
            Spacer()
        }
        .foregroundStyle(theme.textPrimary.color)
        .padding(14)
        .faithGlass(
            cornerRadius: CGFloat(theme.cornerRadius),
            tint: (isLocked ? theme.locked.color : theme.success.color).opacity(0.45),
            interactive: false
        )
    }
}

public struct DailyPassageCard: View {
    @Environment(\.faithTheme) private var theme
    @Environment(\.faithLanguage) private var language
    public var eyebrow: String
    public var passage: SacredPassage
    public var translationID: String

    public init(eyebrow: String, passage: SacredPassage, translationID: String = "WEB") {
        self.eyebrow = eyebrow
        self.passage = passage
        self.translationID = translationID
    }

    public var body: some View {
        FaithCard {
            VStack(alignment: .leading, spacing: 10) {
                FaithMicroLabel(eyebrow)
                if !passage.original.isEmpty {
                    Text(passage.original)
                        .font(.title3)
                        .foregroundStyle(theme.primary.color)
                        .multilineTextAlignment(.leading)
                }
                if !passage.transliteration.isEmpty {
                    Text(passage.transliteration)
                        .font(.subheadline.italic())
                        .foregroundStyle(theme.textSecondary.color)
                }
                Text(FaithL10n.localize(passage, language: language, bibleTranslation: translationID).translation)
                    .faithSerifBody()
                    .foregroundStyle(theme.textPrimary.color)
                Text(passage.reference)
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(theme.secondary.color)
            }
        }
    }
}

public struct StreakSummaryCard: View {
    @Environment(\.faithTheme) private var theme
    @Environment(\.faithBrand) private var brand
    @Environment(\.faithUI) private var ui
    public var streak: Int
    public var longest: Int
    public var completedToday: Bool

    public init(streak: Int, longest: Int, completedToday: Bool) {
        self.streak = streak
        self.longest = longest
        self.completedToday = completedToday
    }

    public var body: some View {
        FaithCard {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    FaithMicroLabel(String(format: ui.dayStreakMicro, streak))
                    Text(ui.days(streak))
                        .font(.title.weight(.semibold))
                        .faithTabularDigits()
                        .foregroundStyle(theme.primary.color)
                    Text("\(ui.longest) \(longest) · \(completedToday ? ui.doneToday : ui.openToday)")
                        .font(.footnote)
                        .foregroundStyle(theme.textSecondary.color)
                }
                Spacer()
                Image(systemName: brand.iconography.streakSymbol)
                    .font(.largeTitle)
                    .foregroundStyle(theme.accent.color)
            }
        }
    }
}

public struct CountdownLabel: View {
    public var date: Date?
    public var title: String

    public init(date: Date?, title: String) {
        self.date = date
        self.title = title
    }

    public var body: some View {
        TimelineView(.periodic(from: .now, by: 1)) { context in
            if let date {
                let remaining = max(0, date.timeIntervalSince(context.date))
                Text("\(title) · \(Self.format(remaining))")
                    .faithTabularDigits()
            } else {
                Text(title)
            }
        }
    }

    public static func format(_ interval: TimeInterval) -> String {
        let total = Int(interval)
        let hours = total / 3600
        let minutes = (total % 3600) / 60
        let seconds = total % 60
        if hours > 0 {
            return String(format: "%dh %02dm", hours, minutes)
        }
        return String(format: "%02dm %02ds", minutes, seconds)
    }
}

public struct EmptyStateView: View {
    @Environment(\.faithTheme) private var theme
    public var symbol: String
    public var title: String
    public var message: String

    public init(symbol: String, title: String, message: String) {
        self.symbol = symbol
        self.title = title
        self.message = message
    }

    public var body: some View {
        VStack(spacing: 10) {
            Image(systemName: symbol)
                .font(.largeTitle)
                .foregroundStyle(theme.accent.color)
            Text(title)
                .font(.headline)
                .foregroundStyle(theme.primary.color)
            Text(message)
                .font(.subheadline)
                .foregroundStyle(theme.textSecondary.color)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(24)
    }
}

private extension View {
    @ViewBuilder
    func faithProminentGlassButton(tint: Color) -> some View {
        if #available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, *) {
            self
                .buttonStyle(.glassProminent)
                .tint(tint)
                .controlSize(.large)
        } else {
            self
                .buttonStyle(.plain)
                .foregroundStyle(Color.white)
                .faithGlass(cornerRadius: 18, tint: tint.opacity(0.55), interactive: true)
        }
    }

    @ViewBuilder
    func faithRegularGlassButton(tint: Color) -> some View {
        if #available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, *) {
            self
                .buttonStyle(.glass)
                .tint(tint)
                .controlSize(.large)
        } else {
            self
                .buttonStyle(.plain)
                .faithGlass(cornerRadius: 18, tint: tint.opacity(0.28), interactive: true)
        }
    }
}
#endif
