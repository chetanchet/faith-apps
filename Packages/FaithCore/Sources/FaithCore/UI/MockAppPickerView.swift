#if canImport(SwiftUI)
import SwiftUI

public struct MockAppPickerView: View {
    @Environment(\.faithTheme) private var theme
    @Environment(\.faithUI) private var ui
    @Binding public var selection: AppSelection
    public var onDone: () -> Void

    public init(selection: Binding<AppSelection>, onDone: @escaping () -> Void) {
        self._selection = selection
        self.onDone = onDone
    }

    public var body: some View {
        NavigationStack {
            List {
                Section {
                    Text(ui.mockPickerNote)
                        .font(.footnote)
                        .foregroundStyle(theme.textSecondary.color)
                }
                ForEach(MockDistractingCatalog.apps) { app in
                    Button {
                        toggle(app)
                    } label: {
                        HStack {
                            Image(systemName: app.symbol)
                                .frame(width: 28)
                                .foregroundStyle(theme.primary.color)
                            Text(app.name)
                                .foregroundStyle(theme.textPrimary.color)
                            Spacer()
                            if selection.applicationIDs.contains(app.id) {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundStyle(theme.accent.color)
                            }
                        }
                    }
                }
            }
            .faithListChrome()
            .navigationTitle(ui.appsToLock)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button(ui.done, action: onDone)
                }
            }
        }
    }

    private func toggle(_ app: DistractingApp) {
        var ids = selection.applicationIDs
        var names = selection.displayNames
        if let index = ids.firstIndex(of: app.id) {
            ids.remove(at: index)
            if let nameIndex = names.firstIndex(of: app.name) {
                names.remove(at: nameIndex)
            }
        } else {
            ids.append(app.id)
            names.append(app.name)
        }
        selection = AppSelection(applicationIDs: ids, displayNames: names)
        FaithHaptics.tap()
    }
}

public struct FaithAppPickerSheet: View {
    @ObservedObject public var session: FaithObservableSession
    public var onDone: () -> Void

    public init(session: FaithObservableSession, onDone: @escaping () -> Void) {
        self.session = session
        self.onDone = onDone
    }

    public var body: some View {
        #if os(iOS) && canImport(FamilyControls)
        if session.usesMockPicker {
            MockAppPickerView(selection: $session.selection) {
                session.persistSelection()
                onDone()
            }
        } else {
            FamilyActivityPickerContainer(session: session, onDone: onDone)
        }
        #else
        MockAppPickerView(selection: $session.selection) {
            session.persistSelection()
            onDone()
        }
        #endif
    }
}

#if os(iOS) && canImport(FamilyControls)
import FamilyControls

private struct FamilyActivityPickerContainer: View {
    @Environment(\.faithUI) private var ui
    @ObservedObject var session: FaithObservableSession
    var onDone: () -> Void
    @State private var familySelection = FamilyActivitySelection()

    var body: some View {
        FamilyActivityPickerSheet(selection: $familySelection) { selection in
            session.persistFamilySelection(selection)
            onDone()
        }
    }
}

public struct FamilyActivityPickerSheet: View {
    @Environment(\.faithUI) private var ui
    @Binding var selection: FamilyActivitySelection
    var onDone: (FamilyActivitySelection) -> Void

    public init(selection: Binding<FamilyActivitySelection>, onDone: @escaping (FamilyActivitySelection) -> Void) {
        self._selection = selection
        self.onDone = onDone
    }

    public var body: some View {
        NavigationStack {
            FamilyActivityPicker(selection: $selection)
                .faithNavigationChrome()
                .navigationTitle(ui.appsToLock)
                .toolbar {
                    ToolbarItem(placement: .confirmationAction) {
                        Button(ui.done) { onDone(selection) }
                    }
                }
        }
    }
}
#endif
#endif
