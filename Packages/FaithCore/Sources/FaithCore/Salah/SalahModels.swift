import Foundation

public enum SalahName: String, Codable, Sendable, CaseIterable, Identifiable {
    case fajr
    case sunrise
    case dhuhr
    case asr
    case maghrib
    case isha

    public var id: String { rawValue }

    public var displayName: String {
        switch self {
        case .fajr: return "Fajr"
        case .sunrise: return "Sunrise"
        case .dhuhr: return "Dhuhr"
        case .asr: return "Asr"
        case .maghrib: return "Maghrib"
        case .isha: return "Isha"
        }
    }

    public var isObligatory: Bool {
        self != .sunrise
    }
}

public enum SalahCalculationMethod: String, Codable, Sendable, CaseIterable, Identifiable {
    case mwl
    case isna
    case egypt
    case makkah
    case karachi
    case tehran

    public var id: String { rawValue }

    public var displayName: String {
        switch self {
        case .mwl: return "Muslim World League"
        case .isna: return "ISNA"
        case .egypt: return "Egyptian General Authority"
        case .makkah: return "Umm al-Qura, Makkah"
        case .karachi: return "University of Islamic Sciences, Karachi"
        case .tehran: return "Institute of Geophysics, Tehran"
        }
    }

    public var fajrAngle: Double {
        switch self {
        case .mwl: return 18.0
        case .isna: return 15.0
        case .egypt: return 19.5
        case .makkah: return 18.5
        case .karachi: return 18.0
        case .tehran: return 17.7
        }
    }

    public var ishaAngle: Double? {
        switch self {
        case .mwl: return 17.0
        case .isna: return 15.0
        case .egypt: return 17.5
        case .makkah: return nil
        case .karachi: return 18.0
        case .tehran: return 14.0
        }
    }

    /// Minutes after Maghrib when Isha is defined by interval rather than angle.
    public var ishaIntervalMinutes: Int? {
        switch self {
        case .makkah: return 90
        default: return nil
        }
    }

    public var maghribAngle: Double? {
        switch self {
        case .tehran: return 4.5
        default: return nil
        }
    }
}

public enum AsrMadhhab: String, Codable, Sendable, CaseIterable, Identifiable {
    case shafi
    case hanafi

    public var id: String { rawValue }

    public var displayName: String {
        switch self {
        case .shafi: return "Shafi / Maliki / Hanbali"
        case .hanafi: return "Hanafi"
        }
    }

    public var shadowFactor: Double {
        switch self {
        case .shafi: return 1
        case .hanafi: return 2
        }
    }
}

public struct SalahTime: Hashable, Sendable, Identifiable {
    public var name: SalahName
    public var date: Date

    public var id: String { name.rawValue }

    public init(name: SalahName, date: Date) {
        self.name = name
        self.date = date
    }
}

public struct SalahDay: Hashable, Sendable {
    public var date: Date
    public var times: [SalahTime]
    public var method: SalahCalculationMethod
    public var madhhab: AsrMadhhab

    public init(date: Date, times: [SalahTime], method: SalahCalculationMethod, madhhab: AsrMadhhab) {
        self.date = date
        self.times = times
        self.method = method
        self.madhhab = madhhab
    }

    public func time(for name: SalahName) -> Date? {
        times.first(where: { $0.name == name })?.date
    }

    public var obligatory: [SalahTime] {
        times.filter { $0.name.isObligatory }
    }
}

public struct GeoLocation: Hashable, Codable, Sendable {
    public var latitude: Double
    public var longitude: Double
    public var timeZoneIdentifier: String

    public init(latitude: Double, longitude: Double, timeZoneIdentifier: String) {
        self.latitude = latitude
        self.longitude = longitude
        self.timeZoneIdentifier = timeZoneIdentifier
    }

    public static let makkah = GeoLocation(latitude: 21.4225, longitude: 39.8262, timeZoneIdentifier: "Asia/Riyadh")
    public static let newYork = GeoLocation(latitude: 40.7128, longitude: -74.0060, timeZoneIdentifier: "America/New_York")
    public static let london = GeoLocation(latitude: 51.5074, longitude: -0.1278, timeZoneIdentifier: "Europe/London")
    public static let karachi = GeoLocation(latitude: 24.8607, longitude: 67.0011, timeZoneIdentifier: "Asia/Karachi")
}
