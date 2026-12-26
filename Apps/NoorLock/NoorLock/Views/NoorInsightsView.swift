import SwiftUI
import FaithCore

struct NoorInsightsView: View {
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
                        FaithCard {
                            VStack(alignment: .leading, spacing: 8) {
                                Text(session.ui.todaysSalahMarks)
                                    .font(.headline)
                                Text(String(format: session.ui.salahMarksFormat, session.tracker.completedIDs.count))
                                    .foregroundStyle(session.brand.theme.textSecondary.color)
                            }
                        }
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
