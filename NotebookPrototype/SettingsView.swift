import SwiftUI

struct SettingsView: View {
    @ObservedObject var router: SettingsRouter

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.xl) {
                profileCard
                specCard
                styleEntryCard
                menuCard
            }
            .padding(AppTheme.Spacing.md)
        }
        .background(AppTheme.Colors.appBackground)
        .navigationTitle("设置")
        .navigationBarTitleDisplayMode(.large)
    }

    private var profileCard: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
            HStack(spacing: AppTheme.Spacing.md) {
                Circle()
                    .fill(AppTheme.Colors.accentSoft)
                    .frame(width: 48, height: 48)
                    .overlay(Text("UI").foregroundStyle(AppTheme.Colors.accent).font(.headline.weight(.semibold)))
                VStack(alignment: .leading, spacing: 4) {
                    Text("UI 设计师")
                        .font(.headline)
                        .foregroundStyle(AppTheme.Colors.primaryText)
                    Text("当前为原型模式，仅展示布局与跳转")
                        .font(.footnote)
                        .foregroundStyle(AppTheme.Colors.secondaryText)
                }
                Spacer()
            }
        }
        .padding(AppTheme.Spacing.lg)
        .background(AppTheme.Colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous).stroke(AppTheme.Colors.border, lineWidth: 1))
    }

    private var specCard: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
            Text("设计规范摘要")
                .font(.headline)
                .foregroundStyle(AppTheme.Colors.primaryText)
            VStack(alignment: .leading, spacing: 10) {
                Text("• 页面采用“列表 - 详情 - 搜索 - 笔记本 - 设置”五段式骨架")
                Text("• 颜色、边框、背景全部走主题变量，支持浅色 / 深色")
                Text("• 交互上先只保留跳转、编辑态切换和筛选入口")
                Text("• 后续可直接替换为真实数据与同步逻辑")
            }
            .font(.subheadline)
            .foregroundStyle(AppTheme.Colors.secondaryText)
        }
        .padding(AppTheme.Spacing.lg)
        .background(AppTheme.Colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous).stroke(AppTheme.Colors.border, lineWidth: 1))
    }

    private var styleEntryCard: some View {
        Button {
            router.path.append(.designSystem)
        } label: {
            InfoRowView(title: "设计规范详情", detail: "颜色、字号、间距、组件状态", icon: "paintpalette.fill")
        }
        .buttonStyle(.plain)
        .padding(AppTheme.Spacing.lg)
        .background(AppTheme.Colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous).stroke(AppTheme.Colors.border, lineWidth: 1))
    }

    private var menuCard: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
            InfoRowView(title: "同步设置", detail: "仅占位", icon: "arrow.triangle.2.circlepath")
            InfoRowView(title: "外观模式", detail: "跟随系统", icon: "circle.lefthalf.filled")
            InfoRowView(title: "关于", detail: "版本 0.1 原型", icon: "info.circle")
        }
        .padding(AppTheme.Spacing.lg)
        .background(AppTheme.Colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous).stroke(AppTheme.Colors.border, lineWidth: 1))
    }
}

struct DesignSystemView: View {
    private let colorTokens: [(String, Color)] = [
        ("背景", AppTheme.Colors.appBackground),
        ("表面", AppTheme.Colors.surface),
        ("高亮表面", AppTheme.Colors.elevatedSurface),
        ("主文本", AppTheme.Colors.primaryText),
        ("次文本", AppTheme.Colors.secondaryText),
        ("边框", AppTheme.Colors.border),
        ("强调色", AppTheme.Colors.accent),
        ("强调浅色", AppTheme.Colors.accentSoft)
    ]

    private let typographyRows: [(String, String)] = [
        ("标题", "Large Title / 28"),
        ("页面标题", "Title 2 / 22"),
        ("正文", "Body / 17"),
        ("辅助文本", "Subheadline / 15"),
        ("注释", "Caption / 12")
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.xl) {
                section(title: "颜色变量") {
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 150), spacing: AppTheme.Spacing.sm)], spacing: AppTheme.Spacing.sm) {
                        ForEach(colorTokens, id: \.0) { token in
                            VStack(alignment: .leading, spacing: 10) {
                                RoundedRectangle(cornerRadius: AppTheme.Radius.md, style: .continuous)
                                    .fill(token.1)
                                    .frame(height: 52)
                                Text(token.0)
                                    .font(.subheadline.weight(.semibold))
                                    .foregroundStyle(AppTheme.Colors.primaryText)
                            }
                            .padding(AppTheme.Spacing.md)
                            .background(AppTheme.Colors.surface)
                            .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous))
                            .overlay(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous).stroke(AppTheme.Colors.border, lineWidth: 1))
                        }
                    }
                }

                section(title: "字体层级") {
                    VStack(spacing: AppTheme.Spacing.sm) {
                        ForEach(typographyRows, id: \.0) { row in
                            HStack {
                                Text(row.0)
                                    .foregroundStyle(AppTheme.Colors.primaryText)
                                Spacer()
                                Text(row.1)
                                    .foregroundStyle(AppTheme.Colors.secondaryText)
                            }
                            .padding(.vertical, 8)
                            Divider().overlay(AppTheme.Colors.border)
                        }
                    }
                    .padding(AppTheme.Spacing.lg)
                    .background(AppTheme.Colors.surface)
                    .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous))
                    .overlay(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous).stroke(AppTheme.Colors.border, lineWidth: 1))
                }

                section(title: "组件状态") {
                    VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
                        HStack(spacing: AppTheme.Spacing.sm) {
                            ChipView(title: "默认")
                            ChipView(title: "选中", selected: true)
                            ChipView(title: "禁用")
                        }
                        VStack(spacing: AppTheme.Spacing.sm) {
                            InfoRowView(title: "按钮", detail: "主要 / 次要 / 文本", icon: "rectangle.portrait")
                            InfoRowView(title: "输入框", detail: "默认 / 聚焦 / 错误", icon: "text.cursor")
                            InfoRowView(title: "卡片", detail: "默认 / 悬浮 / 选中", icon: "square.on.square")
                            InfoRowView(title: "空状态", detail: "无结果 / 无笔记 / 无附件", icon: "tray")
                        }
                    }
                    .padding(AppTheme.Spacing.lg)
                    .background(AppTheme.Colors.surface)
                    .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous))
                    .overlay(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous).stroke(AppTheme.Colors.border, lineWidth: 1))
                }

                section(title: "设计原则") {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("• 全局组件复用，不重复造轮子")
                        Text("• 所有颜色、边框、背景都走主题变量")
                        Text("• 浅色 / 深色双模式保持同一套语义")
                        Text("• 先保证布局与跳转，再逐步接入真实数据")
                    }
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.Colors.secondaryText)
                    .padding(AppTheme.Spacing.lg)
                    .background(AppTheme.Colors.surface)
                    .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous))
                    .overlay(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous).stroke(AppTheme.Colors.border, lineWidth: 1))
                }
            }
            .padding(AppTheme.Spacing.md)
        }
        .background(AppTheme.Colors.appBackground)
        .navigationTitle("设计规范")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func section<Content: View>(title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
            Text(title)
                .font(.headline)
                .foregroundStyle(AppTheme.Colors.primaryText)
            content()
        }
    }
}
