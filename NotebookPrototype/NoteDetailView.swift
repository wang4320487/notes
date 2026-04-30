import SwiftUI

struct NoteDetailView: View {
    let noteId: String
    @State private var isEditing = false
    @State private var title = "产品原型说明"
    @State private var bodyText = "本页面用于记录本期 UI 风格、核心页面、状态流转与后续开发边界。"

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.lg) {
                metadataBar
                if isEditing {
                    editorCard
                } else {
                    readerCard
                }
                attachmentsCard
                tagsCard
            }
            .padding(AppTheme.Spacing.md)
        }
        .background(AppTheme.Colors.appBackground)
        .navigationTitle(isEditing ? "编辑笔记" : "笔记详情")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button(isEditing ? "完成" : "编辑") {
                    isEditing.toggle()
                }
                .foregroundStyle(AppTheme.Colors.accent)
            }
        }
    }

    private var metadataBar: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("笔记 ID：\(noteId)")
                .font(.caption)
                .foregroundStyle(AppTheme.Colors.tertiaryText)
            TextField("", text: $title)
                .font(.title2.weight(.semibold))
                .foregroundStyle(AppTheme.Colors.primaryText)
                .textFieldStyle(.plain)
                .disabled(!isEditing)
            HStack(spacing: AppTheme.Spacing.xs) {
                ChipView(title: "设计规范", selected: true)
                ChipView(title: "产品")
                Spacer()
                Text("最近更新：今天 09:20")
                    .font(.caption)
                    .foregroundStyle(AppTheme.Colors.tertiaryText)
            }
        }
    }

    private var readerCard: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
            Text("正文")
                .font(.headline)
                .foregroundStyle(AppTheme.Colors.primaryText)
            Text(bodyText)
                .font(.body)
                .foregroundStyle(AppTheme.Colors.secondaryText)
                .lineSpacing(4)
            Divider().overlay(AppTheme.Colors.border)
            HStack {
                Label("同步完成", systemImage: "checkmark.circle.fill")
                    .font(.footnote.weight(.medium))
                    .foregroundStyle(AppTheme.Colors.success)
                Spacer()
                Text("只读预览")
                    .font(.footnote)
                    .foregroundStyle(AppTheme.Colors.tertiaryText)
            }
        }
        .padding(AppTheme.Spacing.lg)
        .background(AppTheme.Colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous).stroke(AppTheme.Colors.border, lineWidth: 1))
    }

    private var editorCard: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
            Text("编辑器")
                .font(.headline)
                .foregroundStyle(AppTheme.Colors.primaryText)
            TextEditor(text: $bodyText)
                .frame(minHeight: 240)
                .scrollContentBackground(.hidden)
                .padding(AppTheme.Spacing.sm)
                .background(AppTheme.Colors.elevatedSurface)
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.md, style: .continuous))
            HStack(spacing: AppTheme.Spacing.sm) {
                editorButton("标题", icon: "textformat.size")
                editorButton("列表", icon: "checklist")
                editorButton("附件", icon: "paperclip")
                Spacer()
            }
        }
        .padding(AppTheme.Spacing.lg)
        .background(AppTheme.Colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous).stroke(AppTheme.Colors.border, lineWidth: 1))
    }

    private func editorButton(_ title: String, icon: String) -> some View {
        Label(title, systemImage: icon)
            .font(.footnote.weight(.semibold))
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(AppTheme.Colors.accentSoft)
            .foregroundStyle(AppTheme.Colors.accent)
            .clipShape(Capsule())
    }

    private var attachmentsCard: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
            Text("附件")
                .font(.headline)
                .foregroundStyle(AppTheme.Colors.primaryText)
            InfoRowView(title: "设计稿预览", detail: "PNG · 2.4 MB", icon: "photo")
            InfoRowView(title: "需求文档", detail: "PDF · 1.1 MB", icon: "doc.fill")
        }
        .padding(AppTheme.Spacing.lg)
        .background(AppTheme.Colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous).stroke(AppTheme.Colors.border, lineWidth: 1))
    }

    private var tagsCard: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
            Text("标签")
                .font(.headline)
                .foregroundStyle(AppTheme.Colors.primaryText)
            HStack(spacing: AppTheme.Spacing.xs) {
                ChipView(title: "产品", selected: true)
                ChipView(title: "原型")
                ChipView(title: "规范")
            }
        }
        .padding(AppTheme.Spacing.lg)
        .background(AppTheme.Colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous).stroke(AppTheme.Colors.border, lineWidth: 1))
    }
}
