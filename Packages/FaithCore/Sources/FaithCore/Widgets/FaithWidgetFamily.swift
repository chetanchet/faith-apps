import Foundation

public enum FaithWidgetFamily: String, Sendable {
    case accessoryCircular
    case accessoryRectangular
    case accessoryInline
    case systemSmall
    case systemMedium
}

public enum FaithWidgetRole: String, Sendable {
    case daily
    case streak
    case countdown
}
