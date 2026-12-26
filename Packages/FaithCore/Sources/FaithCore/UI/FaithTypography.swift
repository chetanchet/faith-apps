#if canImport(SwiftUI)
import SwiftUI

public struct FaithMicroLabel: View {
    @Environment(\.faithTheme) private var theme
    public var text: String

    public init(_ text: String) {
        self.text = text
    }

    public var body: some View {
        Text(text.uppercased())
            .font(.caption2.weight(.semibold))
            .tracking(1.6)
            .foregroundStyle(theme.accent.color)
    }
}

public extension View {
    func faithSerifBody() -> some View {
        font(.system(.body, design: .serif))
            .lineSpacing(7)
    }

    func faithTabularDigits() -> some View {
        monospacedDigit()
    }
}
#endif
