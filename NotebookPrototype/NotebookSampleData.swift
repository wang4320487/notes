import Foundation

enum NotebookSampleData {
    static let pinnedNotes: [NotebookItem] = [
        .init(id: "n-001", title: "产品原型说明", summary: "记录本期 UI 风格、核心页面和后续开发边界。", updatedAt: "今天 09:20", tagNames: ["产品", "原型"], isPinned: true),
        .init(id: "n-002", title: "设计规范清单", summary: "颜色、字号、间距、卡片、按钮、状态的统一规范。", updatedAt: "今天 08:15", tagNames: ["规范", "组件"], isPinned: true)
    ]

    static let recentNotes: [NotebookItem] = [
        .init(id: "n-003", title: "会议纪要", summary: "同步需求边界，确认首页、搜索、详情、设置的跳转关系。", updatedAt: "10 分钟前", tagNames: ["会议", "同步"], isPinned: false),
        .init(id: "n-004", title: "待办清单", summary: "整理设计师需要确认的视觉方案和字体方向。", updatedAt: "32 分钟前", tagNames: ["待办"], isPinned: false),
        .init(id: "n-005", title: "灵感收集", summary: "移动端笔记应用的编辑器、侧边栏与卡片样式参考。", updatedAt: "昨天", tagNames: ["灵感", "参考"], isPinned: false),
        .init(id: "n-006", title: "搜索策略", summary: "支持笔记标题、内容、标签、笔记本多维筛选。", updatedAt: "昨天", tagNames: ["搜索", "信息架构"], isPinned: false)
    ]

    static let notebooks: [NotebookGroup] = [
        .init(id: "b-001", title: "全部笔记", count: 128, colorName: "砂岩"),
        .init(id: "b-002", title: "项目规划", count: 34, colorName: "琥珀"),
        .init(id: "b-003", title: "设计规范", count: 18, colorName: "米白"),
        .init(id: "b-004", title: "灵感库", count: 26, colorName: "烟棕")
    ]

    static let tags: [NoteTag] = [
        .init(id: "t-001", name: "产品", count: 21),
        .init(id: "t-002", name: "原型", count: 16),
        .init(id: "t-003", name: "组件", count: 12),
        .init(id: "t-004", name: "规范", count: 10),
        .init(id: "t-005", name: "待办", count: 8),
        .init(id: "t-006", name: "灵感", count: 5)
    ]

    static let recentSearches = ["原型", "笔记规范", "信息架构", "编辑器"]
}
