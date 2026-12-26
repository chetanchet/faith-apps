#if canImport(SwiftUI)
import SwiftUI

private struct FaithThemeKey: EnvironmentKey {
    static let defaultValue = FaithTheme.selah
}

private struct FaithBrandKey: EnvironmentKey {
    static let defaultValue = FaithBrandConfig.selah
}

private struct FaithLanguageKey: EnvironmentKey {
    static let defaultValue = FaithLanguage.english
}

private struct FaithUIKey: EnvironmentKey {
    static let defaultValue = FaithL10n.ui("en")
}

public extension EnvironmentValues {
    var faithTheme: FaithTheme {
        get { self[FaithThemeKey.self] }
        set { self[FaithThemeKey.self] = newValue }
    }

    var faithBrand: FaithBrandConfig {
        get { self[FaithBrandKey.self] }
        set { self[FaithBrandKey.self] = newValue }
    }

    var faithLanguage: FaithLanguage {
        get { self[FaithLanguageKey.self] }
        set { self[FaithLanguageKey.self] = newValue }
    }

    var faithUI: FaithUIStrings {
        get { self[FaithUIKey.self] }
        set { self[FaithUIKey.self] = newValue }
    }
}

public extension View {
    func faithStyled(_ brand: FaithBrandConfig, language: FaithLanguage = .english) -> some View {
        var localized = brand
        localized.copy = FaithL10n.copy(for: brand, language: language)
        localized.tagline = localized.copy.welcomeSubtitle
        return environment(\.faithTheme, brand.theme)
            .environment(\.faithBrand, localized)
            .environment(\.faithLanguage, language)
            .environment(\.faithUI, FaithL10n.ui(language))
            .environment(\.locale, language.locale)
            .environment(\.layoutDirection, language.isRTL ? .rightToLeft : .leftToRight)
            .tint(brand.theme.accent.color)
            .preferredColorScheme(.dark)
            .faithScreenBackground()
    }
}

public extension FaithTheme {
    var backgroundColor: Color { background.color }
    var surfaceColor: Color { surface.color }
    var primaryColor: Color { primary.color }
    var accentColor: Color { accent.color }
    var textPrimaryColor: Color { textPrimary.color }
    var textSecondaryColor: Color { textSecondary.color }
}
#endif
