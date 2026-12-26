#if canImport(SwiftUI)
import SwiftUI

public struct FaithLockScreenPreview: View {
    @Environment(\.faithTheme) private var theme
    @Environment(\.faithBrand) private var brand
    @Environment(\.faithUI) private var ui
    @ObservedObject public var session: FaithObservableSession

    public init(session: FaithObservableSession) {
        self.session = session
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            FaithMicroLabel(ui.lockScreenPreview)
            Text(ui.lockScreenPreviewSubtitle)
                .font(.caption)
                .foregroundStyle(theme.textSecondary.color)

            ZStack {
                RoundedRectangle(cornerRadius: 36, style: .continuous)
                    .fill(theme.background.color)
                FaithAmbientBackground()
                    .clipShape(RoundedRectangle(cornerRadius: 36, style: .continuous))
                VStack(spacing: 18) {
                    Text(Date.now.formatted(date: .omitted, time: .shortened))
                        .font(.system(size: 54, weight: .semibold, design: .serif))
                        .faithTabularDigits()
                        .foregroundStyle(theme.primary.color)
                    HStack(spacing: 14) {
                        widgetChrome {
                            FaithWidgetEntryView(
                                family: .accessoryCircular,
                                model: model(role: .streak)
                            )
                        }
                        .frame(width: 72, height: 72)
                        widgetChrome {
                            FaithWidgetEntryView(
                                family: .accessoryRectangular,
                                model: model(role: .daily)
                            )
                        }
                        .frame(maxWidth: .infinity, minHeight: 72)
                    }
                    widgetChrome {
                        FaithWidgetEntryView(
                            family: .accessoryRectangular,
                            model: model(role: .countdown)
                        )
                    }
                    .frame(maxWidth: .infinity, minHeight: 64)
                }
                .padding(22)
            }
            .frame(maxWidth: .infinity)
            .overlay {
                RoundedRectangle(cornerRadius: 36, style: .continuous)
                    .stroke(Color.white.opacity(0.18), lineWidth: 1)
            }
        }
    }

    private func model(role: FaithWidgetRole) -> FaithWidgetEntryModel {
        FaithWidgetEntryModel(date: Date(), brand: brand, snapshot: session.snapshot, role: role)
    }

    private func widgetChrome<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        content()
            .padding(10)
            .faithGlass(cornerRadius: 18, tint: theme.glassTint.color.opacity(0.22))
    }
}
#endif
