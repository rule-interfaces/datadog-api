public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorSummaryWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var query: String
        public let type: Datadog.MonitorSummaryWidgetDefinition.TypeValue
        public var colorPreference: Datadog.MonitorSummaryWidgetDefinition.ColorPreference?
        public var count: Int64?
        public var description: String?
        public var displayFormat: Datadog.MonitorSummaryWidgetDefinition.DisplayFormat?
        public var hideZeroCounts: Bool?
        public var showLastTriggered: Bool?
        public var showPriority: Bool?
        public var sort: Datadog.MonitorSummaryWidgetDefinition.Sort?
        public var start: Int64?
        public var summaryType: Datadog.MonitorSummaryWidgetDefinition.SummaryType?
        public var title: String?
        public var titleAlign: Datadog.MonitorSummaryWidgetDefinition.TitleAlign?
        public var titleSize: String?

        public init(
            query: String,
            colorPreference: Datadog.MonitorSummaryWidgetDefinition.ColorPreference? = nil,
            count: Int64? = nil,
            description: String? = nil,
            displayFormat: Datadog.MonitorSummaryWidgetDefinition.DisplayFormat? = nil,
            hideZeroCounts: Bool? = nil,
            showLastTriggered: Bool? = nil,
            showPriority: Bool? = nil,
            sort: Datadog.MonitorSummaryWidgetDefinition.Sort? = nil,
            start: Int64? = nil,
            summaryType: Datadog.MonitorSummaryWidgetDefinition.SummaryType? = nil,
            title: String? = nil,
            titleAlign: Datadog.MonitorSummaryWidgetDefinition.TitleAlign? = nil,
            titleSize: String? = nil
        ) {
            self.query = query
            self.colorPreference = colorPreference
            self.count = count
            self.description = description
            self.displayFormat = displayFormat
            self.hideZeroCounts = hideZeroCounts
            self.showLastTriggered = showLastTriggered
            self.showPriority = showPriority
            self.sort = sort
            self.start = start
            self.summaryType = summaryType
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.type = .manageStatus
        }

        private init(
            query: String,
            type: Datadog.MonitorSummaryWidgetDefinition.TypeValue,
            colorPreference: Datadog.MonitorSummaryWidgetDefinition.ColorPreference?,
            count: Int64?,
            description: String?,
            displayFormat: Datadog.MonitorSummaryWidgetDefinition.DisplayFormat?,
            hideZeroCounts: Bool?,
            showLastTriggered: Bool?,
            showPriority: Bool?,
            sort: Datadog.MonitorSummaryWidgetDefinition.Sort?,
            start: Int64?,
            summaryType: Datadog.MonitorSummaryWidgetDefinition.SummaryType?,
            title: String?,
            titleAlign: Datadog.MonitorSummaryWidgetDefinition.TitleAlign?,
            titleSize: String?
        ) {
            self.query = query
            self.type = type
            self.colorPreference = colorPreference
            self.count = count
            self.description = description
            self.displayFormat = displayFormat
            self.hideZeroCounts = hideZeroCounts
            self.showLastTriggered = showLastTriggered
            self.showPriority = showPriority
            self.sort = sort
            self.start = start
            self.summaryType = summaryType
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
        }
    }
}

extension Datadog.MonitorSummaryWidgetDefinition.ColorPreference {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "background": .background
            case "text": .text
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .background: "background"
        case .text: "text"
        case .other(let value): value
        }
    }
}

extension Datadog.MonitorSummaryWidgetDefinition.DisplayFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "counts": .counts
            case "countsAndList": .countsAndList
            case "list": .list
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .counts: "counts"
        case .countsAndList: "countsAndList"
        case .list: "list"
        case .other(let value): value
        }
    }
}

extension Datadog.MonitorSummaryWidgetDefinition.Sort {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "name": .name
            case "group": .group
            case "status": .status
            case "tags": .tags
            case "triggered": .triggered
            case "group,asc": .groupAsc
            case "group,desc": .groupDesc
            case "name,asc": .nameAsc
            case "name,desc": .nameDesc
            case "status,asc": .statusAsc
            case "status,desc": .statusDesc
            case "tags,asc": .tagsAsc
            case "tags,desc": .tagsDesc
            case "triggered,asc": .triggeredAsc
            case "triggered,desc": .triggeredDesc
            case "priority,asc": .priorityAsc
            case "priority,desc": .priorityDesc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .name: "name"
        case .group: "group"
        case .status: "status"
        case .tags: "tags"
        case .triggered: "triggered"
        case .groupAsc: "group,asc"
        case .groupDesc: "group,desc"
        case .nameAsc: "name,asc"
        case .nameDesc: "name,desc"
        case .statusAsc: "status,asc"
        case .statusDesc: "status,desc"
        case .tagsAsc: "tags,asc"
        case .tagsDesc: "tags,desc"
        case .triggeredAsc: "triggered,asc"
        case .triggeredDesc: "triggered,desc"
        case .priorityAsc: "priority,asc"
        case .priorityDesc: "priority,desc"
        case .other(let value): value
        }
    }
}

extension Datadog.MonitorSummaryWidgetDefinition.SummaryType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "monitors": .monitors
            case "groups": .groups
            case "combined": .combined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .monitors: "monitors"
        case .groups: "groups"
        case .combined: "combined"
        case .other(let value): value
        }
    }
}

extension Datadog.MonitorSummaryWidgetDefinition.TitleAlign {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "center": .center
            case "left": .left
            case "right": .right
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .center: "center"
        case .left: "left"
        case .right: "right"
        case .other(let value): value
        }
    }
}

extension Datadog.MonitorSummaryWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MonitorSummaryWidgetDefinition {
    public enum ColorPreference: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case background
        case text
        case other(String)
    }
}

extension Datadog.MonitorSummaryWidgetDefinition {
    public enum DisplayFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case counts
        case countsAndList
        case list
        case other(String)
    }
}

extension Datadog.MonitorSummaryWidgetDefinition {
    public enum Sort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case name
        case group
        case status
        case tags
        case triggered
        case groupAsc
        case groupDesc
        case nameAsc
        case nameDesc
        case statusAsc
        case statusDesc
        case tagsAsc
        case tagsDesc
        case triggeredAsc
        case triggeredDesc
        case priorityAsc
        case priorityDesc
        case other(String)
    }
}

extension Datadog.MonitorSummaryWidgetDefinition {
    public enum SummaryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case monitors
        case groups
        case combined
        case other(String)
    }
}

extension Datadog.MonitorSummaryWidgetDefinition {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.MonitorSummaryWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case manageStatus = "manage_status"
    }
}
