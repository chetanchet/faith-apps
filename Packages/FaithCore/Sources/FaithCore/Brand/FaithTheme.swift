import Foundation

public struct FaithTheme: Hashable, Sendable {
    public var background: FaithColor
    public var surface: FaithColor
    public var surfaceElevated: FaithColor
    public var primary: FaithColor
    public var secondary: FaithColor
    public var accent: FaithColor
    public var textPrimary: FaithColor
    public var textSecondary: FaithColor
    public var textOnPrimary: FaithColor
    public var success: FaithColor
    public var warning: FaithColor
    public var locked: FaithColor
    public var heatmapEmpty: FaithColor
    public var heatmapLow: FaithColor
    public var heatmapMid: FaithColor
    public var heatmapHigh: FaithColor
    public var ambientGlow: FaithColor
    public var ambientHighlight: FaithColor
    public var glassTint: FaithColor
    public var displayFontName: String
    public var bodyFontName: String
    public var cornerRadius: Double
    public var cardRadius: Double

    public init(
        background: FaithColor,
        surface: FaithColor,
        surfaceElevated: FaithColor,
        primary: FaithColor,
        secondary: FaithColor,
        accent: FaithColor,
        textPrimary: FaithColor,
        textSecondary: FaithColor,
        textOnPrimary: FaithColor,
        success: FaithColor,
        warning: FaithColor,
        locked: FaithColor,
        heatmapEmpty: FaithColor,
        heatmapLow: FaithColor,
        heatmapMid: FaithColor,
        heatmapHigh: FaithColor,
        ambientGlow: FaithColor,
        ambientHighlight: FaithColor,
        glassTint: FaithColor,
        displayFontName: String = "Georgia",
        bodyFontName: String = "Avenir Next",
        cornerRadius: Double = 18,
        cardRadius: Double = 26
    ) {
        self.background = background
        self.surface = surface
        self.surfaceElevated = surfaceElevated
        self.primary = primary
        self.secondary = secondary
        self.accent = accent
        self.textPrimary = textPrimary
        self.textSecondary = textSecondary
        self.textOnPrimary = textOnPrimary
        self.success = success
        self.warning = warning
        self.locked = locked
        self.heatmapEmpty = heatmapEmpty
        self.heatmapLow = heatmapLow
        self.heatmapMid = heatmapMid
        self.heatmapHigh = heatmapHigh
        self.ambientGlow = ambientGlow
        self.ambientHighlight = ambientHighlight
        self.glassTint = glassTint
        self.displayFontName = displayFontName
        self.bodyFontName = bodyFontName
        self.cornerRadius = cornerRadius
        self.cardRadius = cardRadius
    }
}

public extension FaithTheme {
    /// Obsidian-navy with a champagne-gold halo — Liquid Glass over a night sanctuary.
    static let selah = FaithTheme(
        background: FaithColor(hex: "070A12"),
        surface: FaithColor(hex: "121A30"),
        surfaceElevated: FaithColor(hex: "1B2744"),
        primary: FaithColor(hex: "F6EEDC"),
        secondary: FaithColor(hex: "D4B56A"),
        accent: FaithColor(hex: "E4C57A"),
        textPrimary: FaithColor(hex: "F7F1E3"),
        textSecondary: FaithColor(hex: "B7C0D4"),
        textOnPrimary: FaithColor(hex: "0B1224"),
        success: FaithColor(hex: "8FCB9B"),
        warning: FaithColor(hex: "E4C57A"),
        locked: FaithColor(hex: "E08A8A"),
        heatmapEmpty: FaithColor(hex: "24304C"),
        heatmapLow: FaithColor(hex: "8A7340"),
        heatmapMid: FaithColor(hex: "C4A35A"),
        heatmapHigh: FaithColor(hex: "F6EEDC"),
        ambientGlow: FaithColor(hex: "E4C57A"),
        ambientHighlight: FaithColor(hex: "F7F1E3"),
        glassTint: FaithColor(hex: "C4A35A")
    )

    /// Deep forest-obsidian with a subtle emerald rim — Liquid Glass over a night masjid.
    static let noorLock = FaithTheme(
        background: FaithColor(hex: "050D0B"),
        surface: FaithColor(hex: "0B2A27"),
        surfaceElevated: FaithColor(hex: "123834"),
        primary: FaithColor(hex: "EAF7F2"),
        secondary: FaithColor(hex: "3DDCB0"),
        accent: FaithColor(hex: "D4B56A"),
        textPrimary: FaithColor(hex: "F3FBF7"),
        textSecondary: FaithColor(hex: "A9C9C0"),
        textOnPrimary: FaithColor(hex: "06201C"),
        success: FaithColor(hex: "5ED0A8"),
        warning: FaithColor(hex: "D4B56A"),
        locked: FaithColor(hex: "E08A8A"),
        heatmapEmpty: FaithColor(hex: "163833"),
        heatmapLow: FaithColor(hex: "2A8A72"),
        heatmapMid: FaithColor(hex: "3DDCB0"),
        heatmapHigh: FaithColor(hex: "EAF7F2"),
        ambientGlow: FaithColor(hex: "1FA88A"),
        ambientHighlight: FaithColor(hex: "3DDCB0"),
        glassTint: FaithColor(hex: "3DDCB0")
    )

    /// Charcoal-maroon obsidian with a warm saffron halo — Liquid Glass over a dusk shrine.
    static let sankalp = FaithTheme(
        background: FaithColor(hex: "100709"),
        surface: FaithColor(hex: "2C1018"),
        surfaceElevated: FaithColor(hex: "3C1822"),
        primary: FaithColor(hex: "FBF4E8"),
        secondary: FaithColor(hex: "E09F3E"),
        accent: FaithColor(hex: "F0B45A"),
        textPrimary: FaithColor(hex: "FBF4E8"),
        textSecondary: FaithColor(hex: "D4B8A4"),
        textOnPrimary: FaithColor(hex: "2A0C14"),
        success: FaithColor(hex: "8FCB9B"),
        warning: FaithColor(hex: "E09F3E"),
        locked: FaithColor(hex: "E08A8A"),
        heatmapEmpty: FaithColor(hex: "7A4A38"),
        heatmapLow: FaithColor(hex: "A86A32"),
        heatmapMid: FaithColor(hex: "E09F3E"),
        heatmapHigh: FaithColor(hex: "FBF4E8"),
        ambientGlow: FaithColor(hex: "C45C26"),
        ambientHighlight: FaithColor(hex: "E09F3E"),
        glassTint: FaithColor(hex: "E09F3E")
    )
}
