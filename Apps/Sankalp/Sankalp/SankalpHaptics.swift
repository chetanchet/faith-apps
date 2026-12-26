import UIKit
import CoreHaptics
import FaithCore

enum SankalpHaptics {
    static func install() {
        FaithHostHaptics.install()
    }
}

enum FaithHostHaptics {
    private static var engine: CHHapticEngine?

    static func install() {
        prepareEngine()
        FaithHaptics.tapHandler = {
            UIImpactFeedbackGenerator(style: .light).impactOccurred()
        }
        FaithHaptics.mediumHandler = {
            UIImpactFeedbackGenerator(style: .medium).impactOccurred()
        }
        FaithHaptics.successHandler = {
            UINotificationFeedbackGenerator().notificationOccurred(.success)
        }
        FaithHaptics.warningHandler = {
            UINotificationFeedbackGenerator().notificationOccurred(.warning)
        }
        FaithHaptics.tickHandler = { intensity in
            let style: UIImpactFeedbackGenerator.FeedbackStyle = intensity > 0.7 ? .medium : .light
            UIImpactFeedbackGenerator(style: style).impactOccurred(intensity: CGFloat(min(max(intensity, 0.2), 1)))
        }
        FaithHaptics.milestoneHandler = {
            playTransient(intensity: 0.9, sharpness: 0.55)
            UINotificationFeedbackGenerator().notificationOccurred(.success)
        }
        FaithHaptics.bloomHandler = {
            playTransient(intensity: 1.0, sharpness: 0.35)
            UINotificationFeedbackGenerator().notificationOccurred(.success)
        }
    }

    private static func prepareEngine() {
        guard CHHapticEngine.capabilitiesForHardware().supportsHaptics else { return }
        engine = try? CHHapticEngine()
        try? engine?.start()
    }

    private static func playTransient(intensity: Float, sharpness: Float) {
        guard let engine else { return }
        let event = CHHapticEvent(
            eventType: .hapticTransient,
            parameters: [
                CHHapticEventParameter(parameterID: .hapticIntensity, value: intensity),
                CHHapticEventParameter(parameterID: .hapticSharpness, value: sharpness)
            ],
            relativeTime: 0
        )
        if let pattern = try? CHHapticPattern(events: [event], parameters: []),
           let player = try? engine.makePlayer(with: pattern) {
            try? player.start(atTime: 0)
        }
    }
}
