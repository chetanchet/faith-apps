#if canImport(SwiftUI)
import SwiftUI

/// Atmospheric wash behind Liquid Glass surfaces so translucency and specular edges read clearly.
public struct FaithAmbientBackground: View {
    @Environment(\.faithTheme) private var theme

    public init() {}

    public var body: some View {
        ZStack {
            theme.background.color
            RadialGradient(
                colors: [
                    theme.ambientGlow.color.opacity(0.42),
                    theme.ambientGlow.color.opacity(0.12),
                    .clear
                ],
                center: UnitPoint(x: 0.72, y: 0.18),
                startRadius: 12,
                endRadius: 380
            )
            LinearGradient(
                colors: [
                    theme.ambientHighlight.color.opacity(0.06),
                    .clear,
                    Color.black.opacity(0.28)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
        }
        .ignoresSafeArea()
        .allowsHitTesting(false)
    }
}

/// Groups nearby glass shapes so iOS 26 can blend them as one Liquid Glass field.
public struct FaithGlassGroup<Content: View>: View {
    public var spacing: CGFloat
    private let content: Content

    public init(spacing: CGFloat = 18, @ViewBuilder content: () -> Content) {
        self.spacing = spacing
        self.content = content()
    }

    public var body: some View {
        if #available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, *) {
            GlassEffectContainer(spacing: spacing) {
                content
            }
        } else {
            content
        }
    }
}

public enum FaithGlassProminence {
    case regular
    case prominent
}

public extension View {
    /// Native Liquid Glass on iOS 26+, with a material fallback for the iOS 17 deployment target.
    @ViewBuilder
    func faithGlass(
        cornerRadius: CGFloat = 26,
        tint: Color? = nil,
        interactive: Bool = false
    ) -> some View {
        let shape = RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
        if #available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, *) {
            modifier(FaithNativeGlassModifier(shape: shape, tint: tint, interactive: interactive))
        } else {
            modifier(FaithFallbackGlassModifier(shape: shape, tint: tint))
        }
    }

    func faithGlassCapsule(tint: Color? = nil, interactive: Bool = false) -> some View {
        faithGlass(cornerRadius: 999, tint: tint, interactive: interactive)
    }

    func faithScreenBackground() -> some View {
        background { FaithAmbientBackground() }
    }

    func faithNavigationChrome() -> some View {
        #if os(iOS)
        toolbarBackground(.hidden, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
        #else
        self
        #endif
    }

    func faithTabChrome() -> some View {
        #if os(iOS)
        toolbarBackground(.hidden, for: .tabBar)
            .toolbarColorScheme(.dark, for: .tabBar)
        #else
        self
        #endif
    }

    func faithListChrome() -> some View {
        scrollContentBackground(.hidden)
            .faithScreenBackground()
            .faithNavigationChrome()
    }
}

@available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, *)
private struct FaithNativeGlassModifier<S: Shape>: ViewModifier {
    var shape: S
    var tint: Color?
    var interactive: Bool

    func body(content: Content) -> some View {
        content.glassEffect(resolvedGlass, in: shape)
    }

    private var resolvedGlass: Glass {
        var glass = interactive ? Glass.regular : Glass.clear
        if let tint {
            glass = glass.tint(tint)
        }
        if interactive {
            glass = glass.interactive()
        }
        return glass
    }
}

private struct FaithFallbackGlassModifier<S: Shape>: ViewModifier {
    var shape: S
    var tint: Color?

    func body(content: Content) -> some View {
        content
            .background {
                shape.fill(.ultraThinMaterial)
            }
            .background {
                if let tint {
                    shape.fill(tint.opacity(0.16))
                }
            }
            .overlay {
                shape.stroke(
                    LinearGradient(
                        colors: [
                            Color.white.opacity(0.55),
                            Color.white.opacity(0.12),
                            Color.white.opacity(0.28)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 0.8
                )
            }
            .shadow(color: Color.black.opacity(0.28), radius: 18, y: 10)
            .shadow(color: Color.white.opacity(0.08), radius: 1, y: -0.5)
    }
}

public struct FaithGlassCircleButton<Label: View>: View {
    @Environment(\.faithTheme) private var theme
    public var size: CGFloat
    public var action: () -> Void
    private let label: Label

    public init(size: CGFloat = 188, action: @escaping () -> Void, @ViewBuilder label: () -> Label) {
        self.size = size
        self.action = action
        self.label = label()
    }

    public var body: some View {
        Button(action: action) {
            label
                .frame(width: size, height: size)
                .foregroundStyle(theme.textPrimary.color)
        }
        .buttonStyle(.plain)
        .faithGlassCircle(tint: theme.glassTint.color.opacity(0.35), interactive: true)
    }
}

public extension View {
    @ViewBuilder
    func faithGlassCircle(tint: Color? = nil, interactive: Bool = false) -> some View {
        if #available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, *) {
            modifier(FaithNativeGlassModifier(shape: Circle(), tint: tint, interactive: interactive))
        } else {
            modifier(FaithFallbackGlassModifier(shape: Circle(), tint: tint))
        }
    }
}
#endif
