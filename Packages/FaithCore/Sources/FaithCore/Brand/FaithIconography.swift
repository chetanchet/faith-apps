import Foundation

public struct FaithIconography: Hashable, Sendable {
    public var appSymbol: String
    public var dailySymbol: String
    public var streakSymbol: String
    public var ritualSymbol: String
    public var lockSymbol: String
    public var librarySymbol: String
    public var journalSymbol: String
    public var insightsSymbol: String
    public var settingsSymbol: String
    public var checkInSymbol: String

    public init(
        appSymbol: String,
        dailySymbol: String,
        streakSymbol: String,
        ritualSymbol: String,
        lockSymbol: String,
        librarySymbol: String,
        journalSymbol: String,
        insightsSymbol: String,
        settingsSymbol: String,
        checkInSymbol: String
    ) {
        self.appSymbol = appSymbol
        self.dailySymbol = dailySymbol
        self.streakSymbol = streakSymbol
        self.ritualSymbol = ritualSymbol
        self.lockSymbol = lockSymbol
        self.librarySymbol = librarySymbol
        self.journalSymbol = journalSymbol
        self.insightsSymbol = insightsSymbol
        self.settingsSymbol = settingsSymbol
        self.checkInSymbol = checkInSymbol
    }
}

public extension FaithIconography {
    static let selah = FaithIconography(
        appSymbol: "book.closed.fill",
        dailySymbol: "text.book.closed.fill",
        streakSymbol: "flame.fill",
        ritualSymbol: "hands.sparkles.fill",
        lockSymbol: "lock.fill",
        librarySymbol: "books.vertical.fill",
        journalSymbol: "pencil.and.list.clipboard",
        insightsSymbol: "chart.bar.fill",
        settingsSymbol: "gearshape.fill",
        checkInSymbol: "checkmark.seal.fill"
    )

    static let noorLock = FaithIconography(
        appSymbol: "moon.stars.fill",
        dailySymbol: "text.book.closed.fill",
        streakSymbol: "flame.fill",
        ritualSymbol: "clock.fill",
        lockSymbol: "lock.fill",
        librarySymbol: "book.fill",
        journalSymbol: "circle.grid.3x3.fill",
        insightsSymbol: "chart.bar.fill",
        settingsSymbol: "gearshape.fill",
        checkInSymbol: "checkmark.seal.fill"
    )

    static let sankalp = FaithIconography(
        appSymbol: "circle.hexagongrid.fill",
        dailySymbol: "text.book.closed.fill",
        streakSymbol: "flame.fill",
        ritualSymbol: "sun.horizon.fill",
        lockSymbol: "lock.fill",
        librarySymbol: "books.vertical.fill",
        journalSymbol: "circle.circle.fill",
        insightsSymbol: "chart.bar.fill",
        settingsSymbol: "gearshape.fill",
        checkInSymbol: "checkmark.seal.fill"
    )
}
