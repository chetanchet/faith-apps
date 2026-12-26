import SwiftUI
import FaithCore

struct SankalpMalaView: View {
    @ObservedObject var session: FaithObservableSession
    @State private var mantraIndex = 0
    @State private var recoil = false

    private var mantra: SacredPassage {
        session.localized(SankalpLibrary.mantras[mantraIndex % SankalpLibrary.mantras.count])
    }

    var body: some View {
        NavigationStack {
            FaithGlassGroup(spacing: 18) {
                VStack(spacing: 20) {
                    VStack(spacing: 8) {
                        Text(mantra.original)
                            .font(.system(.title, design: .serif))
                            .multilineTextAlignment(.center)
                            .foregroundStyle(session.brand.theme.primary.color)
                        Text(mantra.transliteration)
                            .font(.subheadline.italic())
                            .multilineTextAlignment(.center)
                            .foregroundStyle(session.brand.theme.secondary.color)
                        Text(mantra.translation)
                            .faithSerifBody()
                            .multilineTextAlignment(.center)
                            .foregroundStyle(session.brand.theme.textSecondary.color)
                    }
                    .padding(18)
                    .frame(maxWidth: .infinity)
                    .faithGlass(cornerRadius: 26, tint: session.brand.theme.glassTint.color.opacity(0.22))

                    ZStack {
                        ForEach(0..<36, id: \.self) { index in
                            Circle()
                                .fill(index < beadProgress ? session.brand.theme.accent.color : session.brand.theme.heatmapEmpty.color)
                                .frame(width: 10, height: 10)
                                .offset(y: recoil && index == beadProgress ? -112 : -120)
                                .rotationEffect(.degrees(Double(index) / 36 * 360))
                        }
                        FaithGlassCircleButton(size: 168) {
                            session.incrementCounter(goal: 108)
                            withAnimation(.spring(response: 0.2, dampingFraction: 0.38)) {
                                recoil = true
                            }
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.16) {
                                withAnimation(.spring(response: 0.3, dampingFraction: 0.72)) {
                                    recoil = false
                                }
                            }
                        } label: {
                            VStack {
                                Text("\(session.counter)")
                                    .font(.system(size: 48, weight: .semibold, design: .rounded))
                                    .faithTabularDigits()
                                Text(String(format: session.ui.ofCount, 108))
                                    .font(.headline)
                                    .faithTabularDigits()
                            }
                        }
                        .scaleEffect(recoil ? 0.93 : 1)
                        .accessibilityLabel("\(session.ui.japamala) \(session.counter)")
                    }
                    .frame(height: 260)

                    HStack {
                        FaithSecondaryButton(session.ui.resetMala) { session.resetCounter() }
                        FaithSecondaryButton(session.ui.nextMantra) {
                            mantraIndex = (mantraIndex + 1) % SankalpLibrary.mantras.count
                            session.resetCounter()
                        }
                    }
                    Spacer()
                }
            }
            .padding(24)
            .faithScreenBackground()
            .faithNavigationChrome()
            .navigationTitle(session.ui.japamala)
        }
    }

    private var beadProgress: Int {
        let cycle = session.counter % 108
        return Int((Double(cycle) / 108.0) * 36.0)
    }
}
