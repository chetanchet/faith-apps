#if canImport(SwiftUI)
import SwiftUI

public struct OnboardingFlowView: View {
    @Environment(\.faithTheme) private var theme
    @Environment(\.faithBrand) private var brand
    @Environment(\.faithUI) private var ui
    @ObservedObject public var session: FaithObservableSession
    public var onFinished: () -> Void

    @State private var step: OnboardingStep = .welcome
    @State private var showPicker = false
    @State private var slots: [RitualSlot]

    public init(session: FaithObservableSession, onFinished: @escaping () -> Void) {
        self.session = session
        self.onFinished = onFinished
        _slots = State(initialValue: session.ritualSlots)
    }

    public var body: some View {
        VStack(spacing: 0) {
            ProgressView(value: step.progress)
                .tint(theme.accent.color)
                .padding(.horizontal, 24)
                .padding(.vertical, 12)
                .faithGlass(cornerRadius: 18, tint: theme.glassTint.color.opacity(0.2))
                .padding(.horizontal, 20)
                .padding(.top, 16)

            Group {
                switch step {
                case .welcome:
                    welcome
                case .screenTimeHook:
                    hook
                case .selectApps:
                    selectApps
                case .schedule:
                    schedule
                case .streak:
                    streak
                case .paywall:
                    PaywallView(session: session, allowsSkip: true) {
                        finish()
                    }
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .faithScreenBackground()
        .sheet(isPresented: $showPicker) {
            FaithAppPickerSheet(session: session) {
                showPicker = false
            }
        }
    }

    private var welcome: some View {
        padded {
            Spacer()
            Image(systemName: brand.iconography.appSymbol)
                .font(.system(size: 56))
                .foregroundStyle(theme.accent.color)
            Text(brand.copy.welcomeTitle)
                .font(.largeTitle.weight(.semibold))
                .foregroundStyle(theme.primary.color)
            Text(brand.copy.welcomeSubtitle)
                .font(.title3)
                .foregroundStyle(theme.textSecondary.color)
                .multilineTextAlignment(.center)
            FaithLanguagePicker(session: session)
            Spacer()
            FaithPrimaryButton(ui.begin) { advance() }
        }
    }

    private var hook: some View {
        padded {
            Spacer()
            Image(systemName: "hourglass")
                .font(.system(size: 48))
                .foregroundStyle(theme.accent.color)
            Text(brand.copy.screenTimeHookTitle)
                .font(.title.weight(.semibold))
                .foregroundStyle(theme.primary.color)
                .multilineTextAlignment(.center)
            Text(brand.copy.screenTimeHookBody)
                .font(.body)
                .foregroundStyle(theme.textSecondary.color)
                .multilineTextAlignment(.center)
            Spacer()
            FaithPrimaryButton(ui.protectAttention) {
                Task {
                    await session.requestScreenTimeAuthorization()
                    advance()
                }
            }
        }
    }

    private var selectApps: some View {
        padded {
            Text(brand.copy.selectAppsTitle)
                .font(.title.weight(.semibold))
                .foregroundStyle(theme.primary.color)
            Text(brand.copy.selectAppsBody)
                .foregroundStyle(theme.textSecondary.color)
            FaithCard {
                if session.selection.isEmpty {
                    Text(ui.noAppsSelected)
                        .foregroundStyle(theme.textSecondary.color)
                } else {
                    ForEach(session.selection.displayNames, id: \.self) { name in
                        Text(name)
                            .foregroundStyle(theme.primary.color)
                    }
                }
            }
            FaithSecondaryButton(ui.chooseApps) { showPicker = true }
            Spacer()
            FaithPrimaryButton(session.selection.isEmpty ? ui.skipForNow : ui.continueAction) { advance() }
        }
    }

    private var schedule: some View {
        padded {
            Text(brand.copy.scheduleTitle)
                .font(.title.weight(.semibold))
                .foregroundStyle(theme.primary.color)
            Text(brand.copy.scheduleBody)
                .foregroundStyle(theme.textSecondary.color)
            ForEach($slots) { $slot in
                FaithCard {
                    HStack {
                        Text(FaithL10n.ritualTitle(slot, language: session.language, tradition: brand.tradition))
                            .foregroundStyle(theme.primary.color)
                        Spacer()
                        DatePicker(
                            "",
                            selection: Binding(
                                get: { slot.date(on: Date()) ?? Date() },
                                set: { newValue in
                                    let comps = Calendar.current.dateComponents([.hour, .minute], from: newValue)
                                    slot.hour = comps.hour ?? slot.hour
                                    slot.minute = comps.minute ?? slot.minute
                                }
                            ),
                            displayedComponents: .hourAndMinute
                        )
                        .labelsHidden()
                    }
                }
            }
            Spacer()
            FaithPrimaryButton(ui.saveRhythm) {
                session.updateRitualSlots(slots)
                advance()
            }
        }
    }

    private var streak: some View {
        padded {
            Spacer()
            Image(systemName: brand.iconography.streakSymbol)
                .font(.system(size: 48))
                .foregroundStyle(theme.accent.color)
            Text(brand.copy.streakTitle)
                .font(.title.weight(.semibold))
                .foregroundStyle(theme.primary.color)
            Text(brand.copy.streakBody)
                .multilineTextAlignment(.center)
                .foregroundStyle(theme.textSecondary.color)
            Spacer()
            FaithPrimaryButton(ui.committed) { advance() }
        }
    }

    private func padded<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        VStack(spacing: 16, content: content)
            .padding(24)
    }

    private func advance() {
        if let next = OnboardingStep(rawValue: step.rawValue + 1) {
            step = next
        } else {
            finish()
        }
    }

    private func finish() {
        session.completeOnboarding()
        onFinished()
    }
}
#endif
