import Foundation

public struct FaithColor: Hashable, Sendable, Codable {
    public var red: Double
    public var green: Double
    public var blue: Double
    public var opacity: Double

    public init(red: Double, green: Double, blue: Double, opacity: Double = 1) {
        self.red = red
        self.green = green
        self.blue = blue
        self.opacity = opacity
    }

    public init(hex: String, opacity: Double = 1) {
        var value = hex.trimmingCharacters(in: .whitespacesAndNewlines).uppercased()
        if value.hasPrefix("#") { value.removeFirst() }
        var parsed: UInt64 = 0
        Scanner(string: value).scanHexInt64(&parsed)
        let r, g, b: Double
        switch value.count {
        case 6:
            r = Double((parsed & 0xFF0000) >> 16) / 255
            g = Double((parsed & 0x00FF00) >> 8) / 255
            b = Double(parsed & 0x0000FF) / 255
        case 8:
            r = Double((parsed & 0xFF000000) >> 24) / 255
            g = Double((parsed & 0x00FF0000) >> 16) / 255
            b = Double((parsed & 0x0000FF00) >> 8) / 255
        default:
            r = 0; g = 0; b = 0
        }
        self.init(red: r, green: g, blue: b, opacity: opacity)
    }
}

#if canImport(SwiftUI)
import SwiftUI

public extension FaithColor {
    var color: Color {
        Color(red: red, green: green, blue: blue, opacity: opacity)
    }
}
#endif
