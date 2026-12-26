import Foundation

public struct SacredPassage: Hashable, Codable, Sendable, Identifiable {
    public var id: String
    public var title: String
    public var original: String
    public var transliteration: String
    public var translation: String
    public var reference: String
    public var category: String
    public var translationWEB: String?
    public var translationKJV: String?

    public init(
        id: String,
        title: String,
        original: String = "",
        transliteration: String = "",
        translation: String,
        reference: String,
        category: String,
        translationWEB: String? = nil,
        translationKJV: String? = nil
    ) {
        self.id = id
        self.title = title
        self.original = original
        self.transliteration = transliteration
        self.translation = translation
        self.reference = reference
        self.category = category
        self.translationWEB = translationWEB
        self.translationKJV = translationKJV
    }

    public func resolvedTranslation(preferring translationID: String) -> String {
        switch translationID.uppercased() {
        case "KJV":
            return translationKJV ?? translation
        case "WEB":
            return translationWEB ?? translation
        default:
            return translation
        }
    }
}

public struct GuidedPrayer: Hashable, Codable, Sendable, Identifiable {
    public var id: String
    public var title: String
    public var slot: String
    public var body: String
    public var durationMinutes: Int

    public init(id: String, title: String, slot: String, body: String, durationMinutes: Int) {
        self.id = id
        self.title = title
        self.slot = slot
        self.body = body
        self.durationMinutes = durationMinutes
    }
}
