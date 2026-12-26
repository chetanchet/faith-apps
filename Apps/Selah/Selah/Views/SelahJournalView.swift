import SwiftUI
import FaithCore

struct SelahJournalView: View {
    @ObservedObject var session: FaithObservableSession
    @State private var title = ""
    @State private var bodyText = ""

    var body: some View {
        NavigationStack {
            List {
                Section(session.ui.newIntention) {
                    TextField(session.ui.intentionPlaceholder, text: $title)
                    TextField(session.ui.prayerNotePlaceholder, text: $bodyText, axis: .vertical)
                        .lineLimit(3...6)
                    Button(session.ui.saveIntention) {
                        let trimmed = title.trimmingCharacters(in: .whitespacesAndNewlines)
                        guard !trimmed.isEmpty else { return }
                        session.addJournal(title: trimmed, body: bodyText, kind: "intention")
                        title = ""
                        bodyText = ""
                    }
                }
                Section(session.ui.prayerJournal) {
                    if session.journal.isEmpty {
                        EmptyStateView(
                            symbol: "pencil.and.list.clipboard",
                            title: session.ui.noIntentions,
                            message: session.ui.noIntentionsMessage
                        )
                    } else {
                        ForEach(session.journal) { entry in
                            VStack(alignment: .leading, spacing: 4) {
                                Text(entry.title).font(.headline)
                                if !entry.body.isEmpty {
                                    Text(entry.body).font(.subheadline)
                                }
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
