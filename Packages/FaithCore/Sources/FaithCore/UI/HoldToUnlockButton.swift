#if canImport(SwiftUI)
import SwiftUI

public struct HoldToUnlockButton: View {
    @Environment(\.faithTheme) private var theme
    @Environment(\.faithUI) private var ui
    public var title: String
    public var symbol: String
    public var duration: Double
    public var onUnlocked: () -> Void

    @State private var progress: CGFloat = 0
    @State private var isHolding = false
    @State private var bloom = false
    @State private var holdTask: Task<Void, Never>?

    public init(
        title: String,
        symbol: String = "lock.open.fill",
        duration: Double = 1.35,
        onUnlocked: @escaping () -> Void
    ) {
        self.title = title
        self.symbol = symbol
        self.duration = duration
        self.onUnlocked = onUnlocked
    }

    public var body: some View {
        ZStack {
            Capsule()
                .stroke(theme.accent.color.opacity(0.22), lineWidth: 3)
            Capsule()
                .trim(from: 0, to: progress)
                .stroke(
                    AngularGradient(
                        colors: [theme.accent.color, theme.primary.color, theme.accent.color],
                        center: .center
                    ),
                    style: StrokeStyle(lineWidth: 3.5, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
            HStack(spacing: 10) {
                Image(systemName: bloom ? "checkmark.seal.fill" : symbol)
                Text(bloom ? ui.unlockedBloom : (isHolding ? ui.unlocking : title))
                    .font(.headline)
            }
            .foregroundStyle(theme.textPrimary.color)
            .padding(.horizontal, 18)
            .padding(.vertical, 14)
            .frame(maxWidth: .infinity)
            .faithGlassCapsule(tint: theme.accent.color.opacity(0.38), interactive: true)
            .scaleEffect(bloom ? 1.04 : (isHolding ? 0.985 : 1))
            .shadow(color: theme.accent.color.opacity(bloom ? 0.55 : 0.12), radius: bloom ? 22 : 8)
        }
        .frame(height: 64)
        .contentShape(Capsule())
        .gesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in
                    if !isHolding { beginHold() }
                }
                .onEnded { _ in
                    cancelHold()
                }
        )
        .accessibilityLabel(title)
        .accessibilityHint(ui.holdToUnlockHint)
        .accessibilityAddTraits(.isButton)
        .animation(.spring(response: 0.38, dampingFraction: 0.78), value: bloom)
        .animation(.linear(duration: 0.08), value: progress)
    }

    private func beginHold() {
        isHolding = true
        progress = 0
        holdTask?.cancel()
        holdTask = Task { @MainActor in
            let steps = 18
            for step in 1...steps {
                try? await Task.sleep(nanoseconds: UInt64((duration / Double(steps)) * 1_000_000_000))
                if Task.isCancelled { return }
                progress = CGFloat(step) / CGFloat(steps)
                FaithHaptics.tick(intensity: 0.25 + (0.7 * Double(step) / Double(steps)))
            }
            bloom = true
            FaithHaptics.bloom()
            onUnlocked()
            try? await Task.sleep(nanoseconds: 700_000_000)
            bloom = false
            progress = 0
            isHolding = false
        }
    }

    private func cancelHold() {
        guard !bloom else { return }
        holdTask?.cancel()
        holdTask = nil
        isHolding = false
        withAnimation(.easeOut(duration: 0.2)) {
            progress = 0
        }
    }
}
#endif
