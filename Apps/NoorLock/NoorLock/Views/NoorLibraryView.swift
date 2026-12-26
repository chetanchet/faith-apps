import SwiftUI
import FaithCore

struct NoorLibraryView: View {
    @ObservedObject var session: FaithObservableSession

    var body: some View {
        NavigationStack {
            List {
                Section(session.ui.ayahs) {
                    ForEach(NoorLibrary.ayahs) { ayah in
                        passageRow(session.localized(ayah))
                    }
                }
                Section(session.ui.duas) {
                    ForEach(NoorLibrary.duas) { dua in
                        passageRow(session.localized(dua))
                    }
                }
                Section(session.ui.dhikr) {
                    ForEach(NoorLibrary.dhikr) { item in
                        passageRow(session.localized(item))
                    }
                }
            }
            .faithListChrome()
            .navigationTitle(session.copy.libraryTitle)
        }
    }

    private func passageRow(_ passage: SacredPassage) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(passage.original)
                .font(.title3)
            Text(passage.transliteration)
                .font(.subheadline.italic())
                .foregroundStyle(.secondary)
            Text(passage.translation)
            Text(passage.reference)
                .font(.caption.weight(.semibold))
        }
        .padding(.vertical, 4)
    }
}
