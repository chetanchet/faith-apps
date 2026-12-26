import SwiftUI
import FaithCore

struct NoorTasbihView: View {
    @ObservedObject var session: FaithObservableSession
    @State private var phraseIndex = 0
    @State private var recoil = false

    private var phrase: SacredPassage {
        session.localized(NoorLibrary.dhikr[phraseIndex % NoorLibrary.dhikr.count])
    }

    var body: some View {
        NavigationStack {
            FaithGlassGroup(spacing: 20) {
                VStack(spacing: 24) {
                    VStack(spacing: 8) {
                        Text(phrase.original)
                            .font(.system(.largeTitle, design: .serif))
                            .foregroundStyle(session.brand.theme.primary.color)
                        Text(phrase.transliteration)
                            .font(.title3.italic())
                            .foregroundStyle(session.brand.theme.secondary.color)
                        Text(phrase.translation)
                            .faithSerifBody()
                            .foregroundStyle(session.brand.theme.textSecondary.color)
                    }
                    .padding(18)
                    .frame(maxWidth: .infinity)
                    .faithGlass(cornerRadius: 26, tint: session.brand.theme.glassTint.color.opacity(0.22))

                    FaithGlassCircleButton(size: 220) {
                        session.incrementCounter(goal: 33)
                        withAnimation(.spring(response: 0.22, dampingFraction: 0.42)) {
                            recoil = true
                        }
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.16) {
                            withAnimation(.spring(response: 0.28, dampingFraction: 0.7)) {
                                recoil = false
                            }
                        }
                        if session.counter == 33 {
                            phraseIndex = (phraseIndex + 1) % NoorLibrary.dhikr.count
                        }
                    } label: {
                        VStack {
                            Text("\(session.counter)")
                                .font(.system(size: 56, weight: .semibold, design: .rounded))
                                .faithTabularDigits()
                            Text(String(format: session.ui.ofCount, 33))
                                .font(.headline)
                                .faithTabularDigits()
                        }
                    }
                    .scaleEffect(recoil ? 0.92 : 1)
                    .accessibilityLabel("\(session.ui.tasbih) \(session.counter)")

                    HStack {
                        FaithSecondaryButton(session.ui.reset) { session.resetCounter() }
                        FaithSecondaryButton(session.ui.nextDhikr) {
                            phraseIndex = (phraseIndex + 1) % NoorLibrary.dhikr.count
                            session.resetCounter()
                        }
                    }
                    Spacer()
                }
            }
            .padding(24)
            .faithScreenBackground()
            .faithNavigationChrome()
            .navigationTitle(session.ui.tasbih)
        }
    }
}
