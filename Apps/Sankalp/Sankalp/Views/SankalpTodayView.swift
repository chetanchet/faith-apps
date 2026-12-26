import SwiftUI
import FaithCore

struct SankalpTodayView: View {
    @ObservedObject var session: FaithObservableSession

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
                            DailyPassageCard(eyebrow: session.copy.dailyContentTitle, passage: session.localized(SankalpLibrary.dailyShloka()))
                        } schedule: {
                            FaithCard {
                                VStack(alignment: .leading, spacing: 10) {
                                    FaithMicroLabel(session.ui.sandhya)
                                    ForEach(session.ritualSlots) { slot in
                                        Button {
                                            session.toggleTracker(slot.id)
                                        } label: {
                                            HStack {
                                                Image(systemName: session.tracker.isComplete(slot.id) ? "checkmark.circle.fill" : "circle")
                                                    .foregroundStyle(session.brand.theme.secondary.color)
                                                Text(slot.id == "morning" ? session.ui.morningSandhya : (slot.id == "evening" ? session.ui.eveningSandhya : slot.title))
                                                    .foregroundStyle(session.brand.theme.primary.color)
                                                Spacer()
                                                Text(String(format: "%02d:%02d", slot.hour, slot.minute))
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
