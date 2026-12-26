import Foundation

public struct FaithSnapshot: Codable, Equatable, Sendable {
    public var currentStreak: Int
    public var longestStreak: Int
    public var dailyCompleted: Bool
    public var lastCompletionDay: String?
    public var isLocked: Bool
    public var nextRitualDate: Date?
    public var nextRitualTitle: String
    public var dailyTitle: String
    public var dailyBody: String
    public var dailyReference: String
    public var dailyPassageID: String
    public var dailySecondary: String
    public var completionDays: [String]
    public var onboardingCompleted: Bool
    public var isPremium: Bool
    public var selectedAppCount: Int
    public var lockReason: String
    public var updatedAt: Date

    public init(
        currentStreak: Int = 0,
        longestStreak: Int = 0,
        dailyCompleted: Bool = false,
        lastCompletionDay: String? = nil,
        isLocked: Bool = false,
        nextRitualDate: Date? = nil,
        nextRitualTitle: String = "",
        dailyTitle: String = "",
        dailyBody: String = "",
        dailyReference: String = "",
        dailyPassageID: String = "",
        dailySecondary: String = "",
        completionDays: [String] = [],
        onboardingCompleted: Bool = false,
        isPremium: Bool = false,
        selectedAppCount: Int = 0,
        lockReason: String = "",
        updatedAt: Date = Date()
    ) {
        self.currentStreak = currentStreak
        self.longestStreak = longestStreak
        self.dailyCompleted = dailyCompleted
        self.lastCompletionDay = lastCompletionDay
        self.isLocked = isLocked
        self.nextRitualDate = nextRitualDate
        self.nextRitualTitle = nextRitualTitle
        self.dailyTitle = dailyTitle
        self.dailyBody = dailyBody
        self.dailyReference = dailyReference
        self.dailyPassageID = dailyPassageID
        self.dailySecondary = dailySecondary
        self.completionDays = completionDays
        self.onboardingCompleted = onboardingCompleted
        self.isPremium = isPremium
        self.selectedAppCount = selectedAppCount
        self.lockReason = lockReason
        self.updatedAt = updatedAt
    }

    public static let empty = FaithSnapshot()

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        currentStreak = try container.decodeIfPresent(Int.self, forKey: .currentStreak) ?? 0
        longestStreak = try container.decodeIfPresent(Int.self, forKey: .longestStreak) ?? 0
        dailyCompleted = try container.decodeIfPresent(Bool.self, forKey: .dailyCompleted) ?? false
        lastCompletionDay = try container.decodeIfPresent(String.self, forKey: .lastCompletionDay)
        isLocked = try container.decodeIfPresent(Bool.self, forKey: .isLocked) ?? false
        nextRitualDate = try container.decodeIfPresent(Date.self, forKey: .nextRitualDate)
        nextRitualTitle = try container.decodeIfPresent(String.self, forKey: .nextRitualTitle) ?? ""
        dailyTitle = try container.decodeIfPresent(String.self, forKey: .dailyTitle) ?? ""
        dailyBody = try container.decodeIfPresent(String.self, forKey: .dailyBody) ?? ""
        dailyReference = try container.decodeIfPresent(String.self, forKey: .dailyReference) ?? ""
        dailyPassageID = try container.decodeIfPresent(String.self, forKey: .dailyPassageID) ?? ""
        dailySecondary = try container.decodeIfPresent(String.self, forKey: .dailySecondary) ?? ""
        completionDays = try container.decodeIfPresent([String].self, forKey: .completionDays) ?? []
        onboardingCompleted = try container.decodeIfPresent(Bool.self, forKey: .onboardingCompleted) ?? false
        isPremium = try container.decodeIfPresent(Bool.self, forKey: .isPremium) ?? false
        selectedAppCount = try container.decodeIfPresent(Int.self, forKey: .selectedAppCount) ?? 0
        lockReason = try container.decodeIfPresent(String.self, forKey: .lockReason) ?? ""
        updatedAt = try container.decodeIfPresent(Date.self, forKey: .updatedAt) ?? Date()
    }
}
