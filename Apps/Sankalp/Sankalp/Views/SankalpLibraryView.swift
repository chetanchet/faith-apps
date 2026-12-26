import SwiftUI
import FaithCore

struct SankalpLibraryView: View {
    @ObservedObject var session: FaithObservableSession

    var body: some View {
        NavigationStack {
            List {
                Section(session.ui.gita) {
                    ForEach(SankalpLibrary.shlokas) { shloka in
                        passageRow(session.localized(shloka))
                    }
                }
                Section(session.ui.mantras) {
                    ForEach(SankalpLibrary.mantras) { mantra in
                        passageRow(session.localized(mantra))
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
