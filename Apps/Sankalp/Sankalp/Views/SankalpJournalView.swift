import SwiftUI
import FaithCore

struct SankalpJournalView: View {
    @ObservedObject var session: FaithObservableSession
    @State private var intention = ""

    var body: some View {
        NavigationStack {
            List {
                Section(session.ui.todaysSankalp) {
                    TextField(session.ui.sankalpPlaceholder, text: $intention, axis: .vertical)
                    Button(session.ui.sealSankalp) {
                        let trimmed = intention.trimmingCharacters(in: .whitespacesAndNewlines)
                        guard !trimmed.isEmpty else { return }
                        session.addJournal(title: session.copy.journalTitle, body: trimmed, kind: "sankalp")
                        intention = ""
                    }
                }
                Section(session.ui.insights) {
                    InsightsHeatmapCard(days: session.heatmapDays(), summary: session.streakSummary())
                        .listRowInsets(EdgeInsets())
                        .listRowBackground(Color.clear)
                    FaithStreakMedallions(streak: session.snapshot.currentStreak)
                        .listRowInsets(EdgeInsets())
                        .listRowBackground(Color.clear)
                }
                Section(session.ui.pastSankalps) {
                    if session.journal.isEmpty {
                        EmptyStateView(symbol: "leaf.fill", title: session.ui.noSankalp, message: session.ui.noSankalpMessage)
                    } else {
                        ForEach(session.journal) { entry in
                            VStack(alignment: .leading, spacing: 4) {
                                Text(entry.body).font(.body)
                                Text(entry.createdAt.formatted(date: .abbreviated, time: .shortened))
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                }
            }
            .faithListChrome()
            .navigationTitle(session.copy.journalTitle)
        }
    }
}
