import Foundation

public struct FaithLanguage: Hashable, Codable, Sendable, Identifiable {
    public var code: String
    public var nativeDisplayName: String
    public var isRTL: Bool

    public var id: String { code }

    public init(code: String, nativeDisplayName: String, isRTL: Bool) {
        self.code = code
        self.nativeDisplayName = nativeDisplayName
        self.isRTL = isRTL
    }

    public var locale: Locale {
        Locale(identifier: code)
    }

    public static let english = FaithLanguage(code: "en", nativeDisplayName: "English", isRTL: false)
    public static let spanish = FaithLanguage(code: "es", nativeDisplayName: "Español", isRTL: false)
    public static let portugueseBrazil = FaithLanguage(code: "pt-BR", nativeDisplayName: "Português (Brasil)", isRTL: false)
    public static let french = FaithLanguage(code: "fr", nativeDisplayName: "Français", isRTL: false)
    public static let korean = FaithLanguage(code: "ko", nativeDisplayName: "한국어", isRTL: false)
    public static let german = FaithLanguage(code: "de", nativeDisplayName: "Deutsch", isRTL: false)
    public static let italian = FaithLanguage(code: "it", nativeDisplayName: "Italiano", isRTL: false)
    public static let polish = FaithLanguage(code: "pl", nativeDisplayName: "Polski", isRTL: false)
    public static let filipino = FaithLanguage(code: "fil", nativeDisplayName: "Filipino", isRTL: false)
    public static let russian = FaithLanguage(code: "ru", nativeDisplayName: "Русский", isRTL: false)
    public static let ukrainian = FaithLanguage(code: "uk", nativeDisplayName: "Українська", isRTL: false)
    public static let dutch = FaithLanguage(code: "nl", nativeDisplayName: "Nederlands", isRTL: false)
    public static let romanian = FaithLanguage(code: "ro", nativeDisplayName: "Română", isRTL: false)
    public static let swahili = FaithLanguage(code: "sw", nativeDisplayName: "Kiswahili", isRTL: false)
    public static let chineseSimplified = FaithLanguage(code: "zh-Hans", nativeDisplayName: "简体中文", isRTL: false)
    public static let arabic = FaithLanguage(code: "ar", nativeDisplayName: "العربية", isRTL: true)
    public static let indonesian = FaithLanguage(code: "id", nativeDisplayName: "Bahasa Indonesia", isRTL: false)
    public static let turkish = FaithLanguage(code: "tr", nativeDisplayName: "Türkçe", isRTL: false)
    public static let urdu = FaithLanguage(code: "ur", nativeDisplayName: "اردو", isRTL: true)
    public static let malay = FaithLanguage(code: "ms", nativeDisplayName: "Bahasa Melayu", isRTL: false)
    public static let bengali = FaithLanguage(code: "bn", nativeDisplayName: "বাংলা", isRTL: false)
    public static let persian = FaithLanguage(code: "fa", nativeDisplayName: "فارسی", isRTL: true)
    public static let hindi = FaithLanguage(code: "hi", nativeDisplayName: "हिन्दी", isRTL: false)
    public static let telugu = FaithLanguage(code: "te", nativeDisplayName: "తెలుగు", isRTL: false)
    public static let tamil = FaithLanguage(code: "ta", nativeDisplayName: "தமிழ்", isRTL: false)
    public static let gujarati = FaithLanguage(code: "gu", nativeDisplayName: "ગુજરાતી", isRTL: false)

    public static let allKnown: [FaithLanguage] = [
        .english, .spanish, .portugueseBrazil, .french, .korean,
        .german, .italian, .polish, .filipino, .russian, .ukrainian,
        .dutch, .romanian, .swahili, .chineseSimplified,
        .arabic, .indonesian, .turkish, .urdu, .malay, .bengali, .persian,
        .hindi, .telugu, .tamil, .gujarati
    ]

    public static var rtlCodes: Set<String> { ["ar", "ur", "fa"] }

    public static func named(_ code: String) -> FaithLanguage? {
        allKnown.first { $0.code.caseInsensitiveCompare(code) == .orderedSame }
    }

    /// Picks a supported language from a device locale, falling back to English.
    public static func resolve(device: Locale, supported: [FaithLanguage]) -> FaithLanguage {
        let identifiers = [
            device.identifier,
            device.identifier.replacingOccurrences(of: "_", with: "-")
        ]
        for identifier in identifiers {
            if let exact = supported.first(where: { $0.code.caseInsensitiveCompare(identifier) == .orderedSame }) {
                return exact
            }
        }

        let languageCode = (
            device.language.languageCode?.identifier
                ?? device.identifier.split(separator: "-").first.map(String.init)
                ?? device.identifier.split(separator: "_").first.map(String.init)
                ?? ""
        ).lowercased()

        if languageCode == "pt", let brazil = supported.first(where: { $0.code == "pt-BR" }) {
            return brazil
        }
        if languageCode == "zh", let hans = supported.first(where: { $0.code == "zh-Hans" }) {
            return hans
        }
        if languageCode == "tl", let filipino = supported.first(where: { $0.code == "fil" }) {
            return filipino
        }
        if !languageCode.isEmpty,
           let match = supported.first(where: {
               $0.code.lowercased() == languageCode || $0.code.lowercased().hasPrefix(languageCode + "-")
           }) {
            return match
        }

        return supported.first(where: { $0.code == "en" }) ?? .english
    }
}

public extension FaithBrandConfig {
    var supportedLanguages: [FaithLanguage] {
        switch tradition {
        case .christian:
            return [
                .english, .spanish, .portugueseBrazil, .french, .korean,
                .german, .italian, .polish, .filipino, .russian, .ukrainian,
                .dutch, .romanian, .swahili, .chineseSimplified
            ]
        case .muslim:
            return [
                .english, .arabic, .indonesian, .turkish, .urdu,
                .malay, .bengali, .persian, .french, .german
            ]
        case .hindu:
            return [.english, .hindi, .telugu, .tamil, .gujarati]
        }
    }

    func language(matching code: String) -> FaithLanguage? {
        supportedLanguages.first { $0.code.caseInsensitiveCompare(code) == .orderedSame }
    }

    func resolvedLanguage(for locale: Locale = .current) -> FaithLanguage {
        FaithLanguage.resolve(device: locale, supported: supportedLanguages)
    }
}
