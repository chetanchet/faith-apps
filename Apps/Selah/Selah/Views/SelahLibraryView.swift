import SwiftUI
import FaithCore

struct SelahLibraryView: View {
    @ObservedObject var session: FaithObservableSession
    @State private var query = ""

    private var filteredVerses: [SacredPassage] {
        let verses = SelahLibrary.verses.map { session.localized($0) }
        guard !query.isEmpty else { return verses }
        return verses.filter {
            $0.reference.localizedCaseInsensitiveContains(query)
                || $0.translation.localizedCaseInsensitiveContains(query)
        }
    }

    var body: some View {
        NavigationStack {
            List {
                Section(session.ui.guidedPrayers) {
                    ForEach(SelahLibrary.prayers.map { session.localized($0) }) { prayer in
                        VStack(alignment: .leading, spacing: 6) {
                            Text(prayer.title).font(.headline)
                            Text(prayer.body).font(.subheadline)
                        }
                        .padding(.vertical, 4)
                    }
                }
                Section("\(session.ui.verseLibrary) · \(session.settings.preferredBibleTranslation)") {
                    ForEach(filteredVerses) { verse in
                        VStack(alignment: .leading, spacing: 6) {
                            Text(verse.reference).font(.headline)
                            Text(verse.translation)
                                .font(.subheadline)
                        }
                        .padding(.vertical, 4)
                    }
                }
            }
            .searchable(text: $query, prompt: session.ui.searchVerses)
            .faithListChrome()
            .navigationTitle(session.copy.libraryTitle)
        }
    }
}
