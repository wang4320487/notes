import SwiftUI

struct LibraryView: View {
    @ObservedObject var router: LibraryRouter
    private let notebooks = NotebookSampleData.notebooks
    private let tags = NotebookSampleData.tags

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.xl) {
                notebookSection
                tagSection
            }
            .padding(AppTheme.Spacing.md)
        }
        .background(AppTheme.Colors.appBackground)
        .navigationTitle("笔记本")
        .navigationBarTitleDisplayMode(.large)
    }

    private var notebookSection: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
            SectionHeader(title: "笔记本管理", actionTitle: "新建") { }
            VStack(spacing: AppTheme.Spacing.sm) {
                ForEach(notebooks) { notebook in
                    Button {
                        router.path.append(.notebook(notebook.id))
                    } label: {
                        InfoRowView(title: notebook.title, detail: "\(notebook.count) 条笔记", icon: "folder.fill")
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(AppTheme.Spacing.lg)
            .background(AppTheme.Colors.surface)
            .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous).stroke(AppTheme.Colors.border, lineWidth: 1))
        }
    }

    private var tagSection: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
            SectionHeader(title: "标签管理")
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 120), spacing: AppTheme.Spacing.sm)], spacing: AppTheme.Spacing.sm) {
                ForEach(tags) { tag in
                    Button {
                        router.path.append(.note("n-003"))
                    } label: {
                        VStack(alignment: .leading, spacing: 6) {
                            Text(tag.name)
                                .font(.headline)
                                .foregroundStyle(AppTheme.Colors.primaryText)
                            Text("\(tag.count) 条笔记")
                                .font(.footnote)
                                .foregroundStyle(AppTheme.Colors.secondaryText)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(AppTheme.Spacing.md)
                        .background(AppTheme.Colors.surface)
                        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.md, style: .continuous))
                        .overlay(RoundedRectangle(cornerRadius: AppTheme.Radius.md, style: .continuous).stroke(AppTheme.Colors.border, lineWidth: 1))
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}
