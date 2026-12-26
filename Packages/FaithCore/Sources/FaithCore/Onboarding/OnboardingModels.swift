import Foundation

public enum OnboardingStep: Int, CaseIterable, Sendable, Identifiable {
    case welcome
    case screenTimeHook
    case selectApps
    case schedule
    case streak
    case paywall

    public var id: Int { rawValue }

    public var progress: Double {
        Double(rawValue + 1) / Double(OnboardingStep.allCases.count)
    }
}
