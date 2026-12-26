import Foundation

/// Haptics are injected by the host app. Widget extensions must not link
/// `UIImpactFeedbackGenerator`, which is unavailable to application extensions.
public enum FaithHaptics {
    public static var tapHandler: (() -> Void)?
    public static var mediumHandler: (() -> Void)?
    public static var successHandler: (() -> Void)?
    public static var warningHandler: (() -> Void)?
    public static var tickHandler: ((Double) -> Void)?
    public static var milestoneHandler: (() -> Void)?
    public static var bloomHandler: (() -> Void)?

    public static func tap() {
        tapHandler?()
    }

    public static func medium() {
        mediumHandler?()
    }

    public static func success() {
        successHandler?()
    }

    public static func warning() {
        warningHandler?()
    }

    public static func tick(intensity: Double) {
        if let tickHandler {
            tickHandler(intensity)
        } else {
            tap()
        }
    }

    public static func milestone() {
        if let milestoneHandler {
            milestoneHandler()
        } else {
            success()
        }
    }

    public static func bloom() {
        if let bloomHandler {
            bloomHandler()
        } else {
            success()
        }
    }
}
