import SwiftUI

struct RootView: View {
    @StateObject private var notesRouter = NotesRouter()
    @StateObject private var searchRouter = SearchRouter()
    @StateObject private var libraryRouter = LibraryRouter()
    @StateObject private var settingsRouter = SettingsRouter()
    @State private var selectedTab: AppTab = .home

    var body: some View {
        TabView(selection: $selectedTab) {
            NavigationStack(path: $notesRouter.path) {
                HomeView(router: notesRouter)
                    .navigationDestination(for: HomeRoute.self) { route in
                        switch route {
                        case .note(let id):
                            NoteDetailView(noteId: id)
                        case .notebook(let id):
                            NotebookNotesView(notebookId: id)
                        case .tag(let name):
                            TagNotesView(tagName: name)
                        case .composer:
                            ComposerView()
                        }
                    }
                    .sheet(item: $notesRouter.sheet) { destination in
                        switch destination {
                        case .composer:
                            ComposerView()
                        case .filter:
                            FilterSheetView()
                        }
                    }
            }
            .tabItem { Label(AppTab.home.title, systemImage: AppTab.home.systemImage) }
            .tag(AppTab.home)

            NavigationStack(path: $searchRouter.path) {
                SearchView(router: searchRouter)
                    .navigationDestination(for: SearchRoute.self) { route in
                        switch route {
                        case .note(let id):
                            NoteDetailView(noteId: id)
                        case .tag(let name):
                            TagNotesView(tagName: name)
                        case .notebook(let id):
                            NotebookNotesView(notebookId: id)
                        }
                    }
            }
            .tabItem { Label(AppTab.search.title, systemImage: AppTab.search.systemImage) }
            .tag(AppTab.search)

            NavigationStack(path: $libraryRouter.path) {
                LibraryView(router: libraryRouter)
                    .navigationDestination(for: LibraryRoute.self) { route in
                        switch route {
                        case .notebook(let id):
                            NotebookNotesView(notebookId: id)
                        case .note(let id):
                            NoteDetailView(noteId: id)
                        }
                    }
            }
            .tabItem { Label(AppTab.library.title, systemImage: AppTab.library.systemImage) }
            .tag(AppTab.library)

            NavigationStack(path: $settingsRouter.path) {
                SettingsView(router: settingsRouter)
                    .navigationDestination(for: SettingsRoute.self) { route in
                        switch route {
                        case .designSystem:
                            DesignSystemView()
                        }
                    }
            }
                .tabItem { Label(AppTab.settings.title, systemImage: AppTab.settings.systemImage) }
                .tag(AppTab.settings)
        }
        .tint(AppTheme.Colors.accent)
        .background(AppTheme.Colors.appBackground)
    }
}
