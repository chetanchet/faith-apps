#if canImport(SwiftUI)
import SwiftUI

public struct FaithLanguagePicker: View {
    @Environment(\.faithTheme) private var theme
    @Environment(\.faithUI) private var ui
    @ObservedObject public var session: FaithObservableSession

    public init(session: FaithObservableSession) {
        self.session = session
    }

    public var body: some View {
        Picker(ui.language, selection: Binding(
            get: { session.language.code },
            set: { code in
                if let language = session.brand.language(matching: code) {
                    session.setLanguage(language)
                }
            }
        )) {
            ForEach(session.brand.supportedLanguages) { language in
                Text(language.nativeDisplayName).tag(language.code)
            }
        }
        .pickerStyle(.menu)
        .tint(theme.accent.color)
    }
}
#endif
