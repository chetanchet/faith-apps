import SwiftUI
import FaithCore

struct SelahTodayView: View {
    @ObservedObject var session: FaithObservableSession

    private var verse: SacredPassage {
        session.localized(SelahLibrary.dailyVerse(translation: session.settings.preferredBibleTranslation))
    }

    private var prayer: GuidedPrayer {
        let hour = Calendar.current.component(.hour, from: Date())
        let slot: String
        if hour < 11 { slot = "morning" }
        else if hour < 17 { slot = "midday" }
        else { slot = "evening" }
        let raw = DailyContentRotator.prayer(from: SelahLibrary.prayers, slot: slot, salt: "selah.prayer") ?? SelahLibrary.prayers[0]
        return session.localized(raw)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                FaithGlassGroup(spacing: 18) {
                    VStack(alignment: .leading, spacing: 18) {
                        Text(session.copy.welcomeTitle)
                            .font(.system(.largeTitle, design: .serif).weight(.semibold))
                            .foregroundStyle(session.brand.theme.primary.color)
                        Text(session.copy.welcomeSubtitle)
                            .foregroundStyle(session.brand.theme.textSecondary.color)

                        FaithTodayHero(session: session)

                        FaithTodaySecondaryDeck {
                            DailyPassageCard(
                                eyebrow: session.copy.dailyContentTitle,
                                passage: verse,
                                translationID: session.settings.preferredBibleTranslation
                            )
                        } schedule: {
                            FaithCard {
                                VStack(alignment: .leading, spacing: 8) {
                                    FaithMicroLabel(prayer.title)
                                    Text(prayer.body)
                                        .faithSerifBody()
                                        .foregroundStyle(session.brand.theme.textPrimary.color)
                                    Text(String(format: session.ui.minutePrayerFormat, prayer.durationMinutes))
                                        .font(.caption)
                                        .faithTabularDigits()
                                        .foregroundStyle(session.brand.theme.textSecondary.color)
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
