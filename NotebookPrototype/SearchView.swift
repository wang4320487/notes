import SwiftUI

struct SearchView: View {
    @ObservedObject var router: SearchRouter
    @State private var query: String = ""
    private let recentSearches = NotebookSampleData.recentSearches
    private let tags = NotebookSampleData.tags
    private let notes = NotebookSampleData.recentNotes

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.xl) {
                searchField
                recentSearchesSection
                filterPanel
                resultsSection
            }
            .padding(AppTheme.Spacing.md)
        }
        .background(AppTheme.Colors.appBackground)
        .navigationTitle("搜索")
        .navigationBarTitleDisplayMode(.large)
    }

    private var searchField: some View {
        HStack(spacing: AppTheme.Spacing.sm) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(AppTheme.Colors.secondaryText)
            TextField("搜索笔记、标签、笔记本", text: $query)
                .textInputAutocapitalization(.never)
                .disableAutocorrection(true)
            if !query.isEmpty {
                Button("清除") {
                    query = ""
                }
                .font(.footnote.weight(.semibold))
                .foregroundStyle(AppTheme.Colors.accent)
            }
        }
        .padding(.horizontal, AppTheme.Spacing.lg)
        .padding(.vertical, 14)
        .background(AppTheme.Colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous).stroke(AppTheme.Colors.border, lineWidth: 1))
    }

    private var recentSearchesSection: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
            SectionHeader(title: "最近搜索", actionTitle: "清除") { }
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: AppTheme.Spacing.sm) {
                    ForEach(recentSearches, id: \.self) { item in
                        Button(item) {
                            query = item
                        }
                        .buttonStyle(.plain)
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(AppTheme.Colors.secondaryText)
                        .padding(.horizontal, AppTheme.Spacing.md)
                        .padding(.vertical, AppTheme.Spacing.xs)
                        .background(AppTheme.Colors.elevatedSurface)
                        .clipShape(Capsule())
                    }
                }
            }
        }
    }

    private var filterPanel: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
            SectionHeader(title: "筛选条件")
            HStack(spacing: AppTheme.Spacing.sm) {
                ChipView(title: "全部", selected: true)
                ChipView(title: "仅标题")
                ChipView(title: "仅内容")
            }
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: AppTheme.Spacing.sm) {
                    ForEach(tags) { tag in
                        ChipView(title: "\(tag.name) · \(tag.count)")
                    }
                }
            }
            VStack(spacing: AppTheme.Spacing.sm) {
                InfoRowView(title: "笔记本", detail: "全部笔记本", icon: "square.grid.2x2")
                InfoRowView(title: "时间", detail: "最近 30 天", icon: "clock")
                InfoRowView(title: "附件", detail: "含附件", icon: "paperclip")
            }
        }
        .padding(AppTheme.Spacing.lg)
        .background(AppTheme.Colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous).stroke(AppTheme.Colors.border, lineWidth: 1))
    }

    private var resultsSection: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
            SectionHeader(title: "搜索结果")
            if query.isEmpty {
                emptyState
            } else {
                VStack(spacing: AppTheme.Spacing.md) {
                    ForEach(notes) { note in
                        Button {
                            router.path.append(.note(note.id))
                        } label: {
                            NoteCardView(note: note)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
    }

    private var emptyState: some View {
        VStack(spacing: AppTheme.Spacing.md) {
            Image(systemName: "magnifyingglass.circle.fill")
                .font(.system(size: 42))
                .foregroundStyle(AppTheme.Colors.accent)
            Text("暂无结果")
                .font(.headline)
                .foregroundStyle(AppTheme.Colors.primaryText)
            Text("试试搜索“原型”或“设计规范”。")
                .font(.subheadline)
                .foregroundStyle(AppTheme.Colors.secondaryText)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, AppTheme.Spacing.xxl)
        .background(AppTheme.Colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous).stroke(AppTheme.Colors.border, lineWidth: 1))
    }
}
