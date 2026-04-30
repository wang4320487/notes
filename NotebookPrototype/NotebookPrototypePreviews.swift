import SwiftUI

#Preview("Root") {
    RootView()
}

#Preview("首页") {
    NavigationStack {
        HomeView(router: NotesRouter())
    }
}

#Preview("笔记详情") {
    NavigationStack {
        NoteDetailView(noteId: "n-001")
    }
}

#Preview("搜索") {
    NavigationStack {
        SearchView(router: SearchRouter())
    }
}

#Preview("笔记本") {
    NavigationStack {
        LibraryView(router: LibraryRouter())
    }
}

#Preview("设置与规范") {
    NavigationStack {
        SettingsView(router: SettingsRouter())
    }
}
