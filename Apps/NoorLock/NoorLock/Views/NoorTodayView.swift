import SwiftUI
import FaithCore

struct NoorTodayView: View {
    @ObservedObject var session: FaithObservableSession

    private var salahDay: SalahDay {
        let settings = session.settings
        let location = GeoLocation(
            latitude: settings.latitude,
            longitude: settings.longitude,
            timeZoneIdentifier: TimeZone.current.identifier
        )
        let method = SalahCalculationMethod(rawValue: settings.calculationMethod) ?? .mwl
        let madhhab = AsrMadhhab(rawValue: settings.asrMadhhab) ?? .shafi
        return SalahCalculator.day(on: Date(), location: location, method: method, madhhab: madhhab)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                FaithGlassGroup(spacing: 18) {
                    VStack(alignment: .leading, spacing: 18) {
                        Text(session.copy.welcomeTitle)
                            .font(.system(.largeTitle, design: .serif).weight(.semibold))
                            .foregroundStyle(session.brand.theme.primary.color)
                        Text("\(session.settings.locationName) · \(session.ui.methodName(SalahCalculationMethod(rawValue: session.settings.calculationMethod) ?? .mwl))")
                            .foregroundStyle(session.brand.theme.textSecondary.color)

                        FaithTodayHero(session: session)

                        FaithTodaySecondaryDeck {
                            DailyPassageCard(eyebrow: session.copy.dailyContentTitle, passage: session.localized(NoorLibrary.dailyAyah()))
                        } schedule: {
                            FaithCard {
                                VStack(alignment: .leading, spacing: 10) {
                                    FaithMicroLabel(session.ui.fivePrayers)
                                    ForEach(salahDay.obligatory) { salah in
                                        Button {
                                            session.toggleTracker(salah.name.rawValue)
                                        } label: {
                                            HStack {
                                                Image(systemName: session.tracker.isComplete(salah.name.rawValue) ? "checkmark.circle.fill" : "circle")
                                                    .foregroundStyle(session.brand.theme.secondary.color)
                                                Text(session.ui.salahName(salah.name))
                                                    .foregroundStyle(session.brand.theme.primary.color)
                                                Spacer()
                                                Text(salah.date.formatted(date: .omitted, time: .shortened))
                                                    .faithTabularDigits()
                                                    .foregroundStyle(session.brand.theme.textSecondary.color)
                                            }
                                        }
                                        .buttonStyle(.plain)
                                    }
                                }
                            }
                        } streak: {
                            VStack(spacing: 12) {
                                StreakSummaryCard(
                                    streak: session.snapshot.currentStreak,
                                    longest: session.snapshot.longestStreak,
                                    completedToday: session.snapshot.dailyCompleted
                                )
                                FaithStreakMedallions(streak: session.snapshot.currentStreak)
                            }
                        }
                    }
                }
                .padding(20)
            }
            .faithScreenBackground()
            .faithNavigationChrome()
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
