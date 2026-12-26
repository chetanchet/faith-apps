import Foundation

public enum BlockerAuthorizationStatus: String, Codable, Sendable {
    case notDetermined
    case denied
    case approved
    case unavailable
}

public struct DistractingApp: Hashable, Codable, Sendable, Identifiable {
    public var id: String
    public var name: String
    public var symbol: String

    public init(id: String, name: String, symbol: String) {
        self.id = id
        self.name = name
        self.symbol = symbol
    }
}

public struct AppSelection: Codable, Equatable, Sendable {
    public var applicationIDs: [String]
    public var displayNames: [String]
    public var encodedSelection: Data?

    public init(applicationIDs: [String] = [], displayNames: [String] = [], encodedSelection: Data? = nil) {
        self.applicationIDs = applicationIDs
        self.displayNames = displayNames
        self.encodedSelection = encodedSelection
    }

    public static let empty = AppSelection()

    public var count: Int {
        max(applicationIDs.count, displayNames.count)
    }

    public var isEmpty: Bool { count == 0 }
}

public struct BlockSchedule: Codable, Equatable, Sendable {
    public var start: Date
    public var end: Date
    public var repeatsDaily: Bool
    public var label: String

    public init(start: Date, end: Date, repeatsDaily: Bool = true, label: String) {
        self.start = start
        self.end = end
        self.repeatsDaily = repeatsDaily
        self.label = label
    }
}

public enum MockDistractingCatalog {
    public static let apps: [DistractingApp] = [
        DistractingApp(id: "instagram", name: "Instagram", symbol: "camera.fill"),
        DistractingApp(id: "tiktok", name: "TikTok", symbol: "music.note"),
        DistractingApp(id: "youtube", name: "YouTube", symbol: "play.rectangle.fill"),
        DistractingApp(id: "x", name: "X", symbol: "bubble.left.fill"),
        DistractingApp(id: "safari", name: "Safari", symbol: "safari.fill"),
        DistractingApp(id: "games", name: "Games", symbol: "gamecontroller.fill"),
        DistractingApp(id: "netflix", name: "Netflix", symbol: "tv.fill"),
        DistractingApp(id: "reddit", name: "Reddit", symbol: "text.bubble.fill")
    ]
}

public enum AppBlockerError: Error, LocalizedError, Equatable {
    case notAuthorized
    case emptySelection
    case unavailableOnThisPlatform
    case underlying(String)

    public var errorDescription: String? {
        switch self {
        case .notAuthorized:
            return "Screen Time permission is required to lock apps."
        case .emptySelection:
            return "Select at least one app to lock."
        case .unavailableOnThisPlatform:
            return "Family Controls is unavailable in this environment."
        case .underlying(let message):
            return message
        }
    }
}
