import SwiftUI
import FaithCore

struct SelahInsightsView: View {
    @ObservedObject var session: FaithObservableSession

    var body: some View {
        NavigationStack {
            ScrollView {
                FaithGlassGroup(spacing: 16) {
                    VStack(spacing: 16) {
                        StreakSummaryCard(
                            streak: session.snapshot.currentStreak,
                            longest: session.snapshot.longestStreak,
                            completedToday: session.snapshot.dailyCompleted
                        )
                        InsightsHeatmapCard(days: session.heatmapDays(), summary: session.streakSummary())
                        FaithStreakMedallions(streak: session.snapshot.currentStreak)
                    }
                }
                .padding(20)
            }
            .faithScreenBackground()
            .faithNavigationChrome()
            .navigationTitle(session.copy.insightsTitle)
        }
    }
}
