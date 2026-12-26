#if canImport(SwiftUI)
import SwiftUI

public struct PaywallView: View {
    @Environment(\.faithTheme) private var theme
    @Environment(\.faithBrand) private var brand
    @Environment(\.faithUI) private var ui
    @ObservedObject public var session: FaithObservableSession
    public var allowsSkip: Bool
    public var onFinished: () -> Void

    @State private var selected: SubscriptionPlan = .annual
    @State private var isPurchasing = false
    @State private var message: String?

    public init(session: FaithObservableSession, allowsSkip: Bool = true, onFinished: @escaping () -> Void) {
        self.session = session
        self.allowsSkip = allowsSkip
        self.onFinished = onFinished
    }

    public var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text(brand.copy.paywallTitle)
                    .font(.system(.largeTitle, design: .serif).weight(.semibold))
                    .foregroundStyle(theme.primary.color)
                Text(brand.copy.paywallSubtitle)
                    .font(.body)
                    .foregroundStyle(theme.textSecondary.color)

                FaithLockScreenPreview(session: session)

                VStack(alignment: .leading, spacing: 10) {
                    benefit(ui.benefitLock)
                    benefit(ui.benefitWidgets)
                    benefit(ui.benefitLibrary)
                    benefit(ui.benefitRestore)
                }

                ForEach(session.subscriptionProducts) { product in
                    Button {
                        selected = product.plan
                    } label: {
                        planRow(product)
                    }
                    .buttonStyle(.plain)
                }

                if let message {
                    Text(message)
                        .font(.footnote)
                        .foregroundStyle(theme.locked.color)
                }

                FaithPrimaryButton(isPurchasing ? ui.processing : ui.startTrial, symbol: "sparkles") {
                    Task { await purchase() }
                }
                .disabled(isPurchasing)

                Button(ui.restorePurchases) {
                    Task { await restore() }
                }
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(theme.secondary.color)
                .frame(maxWidth: .infinity)

                if allowsSkip {
                    Button(ui.continueLimited) {
                        onFinished()
                    }
                    .font(.footnote)
                    .foregroundStyle(theme.textSecondary.color)
                    .frame(maxWidth: .infinity)
                }

                Text(ui.paymentDisclaimer)
                    .font(.caption2)
                    .foregroundStyle(theme.textSecondary.color)
            }
            .padding(24)
        }
        .faithScreenBackground()
        .task {
            await session.loadProducts()
        }
    }

    private func benefit(_ text: String) -> some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: "checkmark.circle.fill")
                .foregroundStyle(theme.accent.color)
            Text(text)
                .foregroundStyle(theme.textPrimary.color)
        }
    }

    private func planRow(_ product: SubscriptionProduct) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(product.plan == .weekly ? ui.weekly : ui.annual)
                        .font(.headline)
                    if product.isBestValue {
                        Text(ui.bestValue)
                            .font(.caption2.weight(.bold))
                            .padding(.horizontal, 6)
                            .padding(.vertical, 3)
                            .background(theme.accent.color)
                            .foregroundStyle(theme.primary.color)
                            .clipShape(Capsule())
                    }
                }
                Text("\(product.displayPrice) \(product.plan == .weekly ? ui.perWeek : ui.perYear)")
                    .font(.subheadline)
                    .faithTabularDigits()
                    .foregroundStyle(theme.textSecondary.color)
                if product.trialLabel != nil {
                    Text(product.plan == .weekly ? ui.trial3 : ui.trial7)
                        .font(.caption)
                        .foregroundStyle(theme.secondary.color)
                }
            }
            Spacer()
            Image(systemName: selected == product.plan ? "largecircle.fill.circle" : "circle")
                .foregroundStyle(theme.primary.color)
        }
        .padding(16)
        .faithGlass(
            cornerRadius: CGFloat(theme.cornerRadius),
            tint: (selected == product.plan ? theme.accent.color : theme.glassTint.color).opacity(selected == product.plan ? 0.42 : 0.18),
            interactive: true
        )
        .foregroundStyle(theme.primary.color)
    }

    private func purchase() async {
        isPurchasing = true
        defer { isPurchasing = false }
        do {
            try await session.purchase(selected)
            FaithHaptics.success()
            onFinished()
        } catch {
            message = error.localizedDescription
        }
    }

    private func restore() async {
        do {
            try await session.restorePurchases()
            if session.isPremium {
                onFinished()
            } else {
                message = ui.noSubscription
            }
        } catch {
            message = error.localizedDescription
        }
    }
}
#endif
