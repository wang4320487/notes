import SwiftUI

struct ComposerView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var title = ""
    @State private var content = ""

    var body: some View {
        NavigationStack {
            Form {
                Section("标题") {
                    TextField("请输入标题", text: $title)
                }
                Section("正文") {
                    TextEditor(text: $content)
                        .frame(minHeight: 220)
                }
                Section("状态") {
                    Text("新建笔记")
                }
            }
            .navigationTitle("新建笔记")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("取消") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("保存") { dismiss() }
                }
            }
        }
    }
}

struct FilterSheetView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            Form {
                Section("时间") {
                    Text("最近 30 天")
                }
                Section("范围") {
                    Text("全部笔记本")
                }
                Section("附件") {
                    Text("包含附件")
                }
            }
            .navigationTitle("筛选")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("关闭") { dismiss() }
                }
            }
        }
    }
}

struct NotebookNotesView: View {
    let notebookId: String
    private let notes = NotebookSampleData.recentNotes

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
                Text("笔记本：\(notebookId)")
                    .font(.title2.weight(.semibold))
                    .foregroundStyle(AppTheme.Colors.primaryText)
                ForEach(notes) { note in
                    NoteCardView(note: note)
                }
            }
            .padding(AppTheme.Spacing.md)
        }
        .background(AppTheme.Colors.appBackground)
        .navigationTitle("笔记本详情")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct TagNotesView: View {
    let tagName: String
    private let notes = NotebookSampleData.recentNotes

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
                Text("标签：\(tagName)")
                    .font(.title2.weight(.semibold))
                    .foregroundStyle(AppTheme.Colors.primaryText)
                ForEach(notes) { note in
                    NoteCardView(note: note)
                }
            }
            .padding(AppTheme.Spacing.md)
        }
        .background(AppTheme.Colors.appBackground)
        .navigationTitle("标签结果")
        .navigationBarTitleDisplayMode(.inline)
    }
}
