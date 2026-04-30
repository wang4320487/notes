import Foundation

struct NotebookItem: Identifiable, Hashable {
    let id: String
    var title: String
    var summary: String
    var updatedAt: String
    var tagNames: [String]
    var isPinned: Bool
}

struct NotebookGroup: Identifiable, Hashable {
    let id: String
    var title: String
    var count: Int
    var colorName: String
}

struct NoteTag: Identifiable, Hashable {
    let id: String
    var name: String
    var count: Int
}

enum AppTab: Hashable, CaseIterable, Identifiable {
    case home
    case search
    case library
    case settings

    var id: String {
        switch self {
        case .home: "home"
        case .search: "search"
        case .library: "library"
        case .settings: "settings"
        }
    }

    var title: String {
        switch self {
        case .home: "首页"
        case .search: "搜索"
        case .library: "笔记本"
        case .settings: "设置"
        }
    }

    var systemImage: String {
        switch self {
        case .home: "house.fill"
        case .search: "magnifyingglass"
        case .library: "square.grid.2x2.fill"
        case .settings: "gearshape.fill"
        }
    }
}

enum HomeRoute: Hashable {
    case note(String)
    case notebook(String)
    case tag(String)
    case composer
}

enum SearchRoute: Hashable {
    case note(String)
    case tag(String)
    case notebook(String)
}

enum LibraryRoute: Hashable {
    case notebook(String)
    case note(String)
}

enum SheetDestination: Identifiable, Hashable {
    case composer
    case filter

    var id: String {
        switch self {
        case .composer: "composer"
        case .filter: "filter"
        }
    }
}

enum SettingsRoute: Hashable {
    case designSystem
}
