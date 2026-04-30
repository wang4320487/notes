import SwiftUI

@MainActor
final class NotesRouter: ObservableObject {
    @Published var path: [HomeRoute] = []
    @Published var sheet: SheetDestination?

    func open(_ route: HomeRoute) {
        path.append(route)
    }
}

@MainActor
final class SearchRouter: ObservableObject {
    @Published var path: [SearchRoute] = []
}

@MainActor
final class LibraryRouter: ObservableObject {
    @Published var path: [LibraryRoute] = []
}

@MainActor
final class SettingsRouter: ObservableObject {
    @Published var path: [SettingsRoute] = []
}
