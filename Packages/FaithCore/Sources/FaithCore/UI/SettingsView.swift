#if canImport(SwiftUI)
import SwiftUI

public struct FaithSettingsView: View {
    @Environment(\.faithTheme) private var theme
    @Environment(\.faithBrand) private var brand
    @Environment(\.faithUI) private var ui
    @ObservedObject public var session: FaithObservableSession
    @State private var showPaywall = false
    @State private var showPicker = false

    public init(session: FaithObservableSession) {
        self.session = session
    }

    public var body: some View {
        NavigationStack {
            Form {
                Section(ui.language) {
                    FaithLanguagePicker(session: session)
                    Text(ui.languageFooter)
                        .font(.footnote)
                        .foregroundStyle(theme.textSecondary.color)
                }

                Section(ui.protection) {
                    LabeledContent(ui.lockedApps, value: "\(session.selection.count)")
                    Button(ui.editLockedApps) { showPicker = true }
                    Toggle(ui.lockDuringWindows, isOn: Binding(
                        get: { session.settings.lockDuringRitualWindows },
                        set: { value in
                            var settings = session.settings
                            settings.lockDuringRitualWindows = value
                            session.updateSettings(settings)
                        }
                    ))
                    LabeledContent(ui.status, value: session.snapshot.isLocked ? ui.locked : ui.open)
                }

                if brand.tradition == .christian {
                    Section(ui.bible) {
                        Picker(ui.translation, selection: Binding(
                            get: { session.settings.preferredBibleTranslation },
                            set: { value in
                                var settings = session.settings
                                settings.preferredBibleTranslation = value
                                session.updateSettings(settings)
                                session.refresh(library: [])
                            }
                        )) {
                            Text("WEB").tag("WEB")
                            Text("KJV").tag("KJV")
                        }
                    }
                }

                if brand.tradition == .muslim {
                    Section(ui.salahCalculation) {
                        TextField(ui.locationName, text: Binding(
                            get: { session.settings.locationName },
                            set: { value in
                                var settings = session.settings
                                settings.locationName = value
                                session.updateSettings(settings)
                            }
                        ))
                        Picker(ui.method, selection: Binding(
                            get: { session.settings.calculationMethod },
                            set: { value in
                                var settings = session.settings
                                settings.calculationMethod = value
                                session.updateSettings(settings)
                            }
                        )) {
                            ForEach(SalahCalculationMethod.allCases) { method in
                                Text(ui.methodName(method)).tag(method.rawValue)
                            }
                        }
                        Picker(ui.asr, selection: Binding(
                            get: { session.settings.asrMadhhab },
                            set: { value in
                                var settings = session.settings
                                settings.asrMadhhab = value
                                session.updateSettings(settings)
                            }
                        )) {
                            ForEach(AsrMadhhab.allCases) { madhhab in
                                Text(ui.madhhabName(madhhab)).tag(madhhab.rawValue)
                            }
                        }
                        Stepper(
                            "\(ui.latitude) \(session.settings.latitude, specifier: "%.2f")",
                            value: Binding(
                                get: { session.settings.latitude },
                                set: { value in
                                    var settings = session.settings
                                    settings.latitude = value
                                    session.updateSettings(settings)
                                }
                            ),
                            in: -66...66,
                            step: 0.5
                        )
                        Stepper(
                            "\(ui.longitude) \(session.settings.longitude, specifier: "%.2f")",
                            value: Binding(
                                get: { session.settings.longitude },
                                set: { value in
                                    var settings = session.settings
                                    settings.longitude = value
                                    session.updateSettings(settings)
                                }
                            ),
                            in: -180...180,
                            step: 0.5
                        )
                    }
                }

                Section(ui.premium) {
                    LabeledContent(ui.entitlement, value: session.isPremium ? ui.premium : ui.free)
                    Button(session.isPremium ? ui.managePremium : ui.upgrade) { showPaywall = true }
                    Button(ui.restorePurchases) {
                        Task { try? await session.restorePurchases() }
                    }
                }

                Section(ui.about) {
                    LabeledContent(ui.app, value: brand.appName)
                    LabeledContent(ui.appGroup, value: brand.appGroupID)
                    Text(ui.screenTimeNote)
                        .font(.footnote)
                        .foregroundStyle(theme.textSecondary.color)
                }
            }
            .faithListChrome()
            .navigationTitle(brand.copy.settingsTitle)
            .sheet(isPresented: $showPaywall) {
                PaywallView(session: session) { showPaywall = false }
                    .faithStyled(brand, language: session.language)
            }
            .sheet(isPresented: $showPicker) {
                FaithAppPickerSheet(session: session) {
                    showPicker = false
                }
            }
        }
    }
}
#endif
