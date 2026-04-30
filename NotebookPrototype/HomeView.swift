import SwiftUI

struct HomeView: View {
    @ObservedObject var router: NotesRouter

    private let notebooks = NotebookSampleData.notebooks
    private let pinnedNotes = NotebookSampleData.pinnedNotes
    private let recentNotes = NotebookSampleData.recentNotes
    @State private var selectedNotebookId: String = "b-001"

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.xl) {
                header
                searchBar
                notebookStrip
                if !pinnedNotes.isEmpty {
                    notesSection(title: "置顶笔记", notes: pinnedNotes, showPinnedBadge: true)
                }
                notesSection(title: "最近编辑", notes: recentNotes, showPinnedBadge: false)
            }
            .padding(.horizontal, AppTheme.Spacing.md)
            .padding(.top, AppTheme.Spacing.md)
            .padding(.bottom, AppTheme.Spacing.xl)
        }
        .background(AppTheme.Colors.appBackground)
        .navigationTitle("全部笔记")
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    router.sheet = .composer
                } label: {
                    Image(systemName: "square.and.pencil")
                        .font(.headline)
                        .foregroundStyle(AppTheme.Colors.accent)
                }
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("今天也记录一点东西")
                .font(.title3.weight(.semibold))
                .foregroundStyle(AppTheme.Colors.primaryText)
            Text("清晰列表、高效搜索、统一编辑器，先把骨架搭稳。")
                .font(.subheadline)
                .foregroundStyle(AppTheme.Colors.secondaryText)
        }
    }

    private var searchBar: some View {
        Button {
            router.open(.note("n-003"))
        } label: {
            HStack(spacing: AppTheme.Spacing.sm) {
                Image(systemName: "magnifyingglass")
                Text("搜索笔记、标签、笔记本")
                    .foregroundStyle(AppTheme.Colors.secondaryText)
                Spacer()
                Text("⌘F")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(AppTheme.Colors.tertiaryText)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 5)
                    .background(AppTheme.Colors.elevatedSurface)
                    .clipShape(Capsule())
            }
            .font(.subheadline)
            .padding(.horizontal, AppTheme.Spacing.lg)
            .padding(.vertical, 14)
            .background(AppTheme.Colors.surface)
            .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous)
                    .stroke(AppTheme.Colors.border, lineWidth: 1)
            )
        }
    }

    private var notebookStrip: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
            SectionHeader(title: "笔记本", actionTitle: "管理") {
                router.open(.notebook("b-002"))
            }
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: AppTheme.Spacing.sm) {
                    ForEach(notebooks) { notebook in
                        ChipView(title: "\(notebook.title) · \(notebook.count)", selected: notebook.id == selectedNotebookId)
                            .onTapGesture {
                                selectedNotebookId = notebook.id
                                router.open(.notebook(notebook.id))
                            }
                    }
                }
                .padding(.vertical, 2)
            }
        }
    }

    private func notesSection(title: String, notes: [NotebookItem], showPinnedBadge: Bool) -> some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
            SectionHeader(title: title, actionTitle: "查看全部") {
                router.sheet = .filter
            }
            VStack(spacing: AppTheme.Spacing.md) {
                ForEach(notes) { note in
                    Button {
                        router.open(.note(note.id))
                    } label: {
                        NoteCardView(note: note)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}
