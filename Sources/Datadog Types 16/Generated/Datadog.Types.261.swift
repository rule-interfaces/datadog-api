public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckStatusWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var check: String
        public var grouping: Datadog.CheckStatusWidgetDefinition.Grouping
        public let type: Datadog.CheckStatusWidgetDefinition.TypeValue
        public var description: String?
        public var group: String?
        public var groupBy: [String]?
        public var tags: [String]?
        public var time: Datadog.WidgetTime?
        public var title: String?
        public var titleAlign: Datadog.CheckStatusWidgetDefinition.TitleAlign?
        public var titleSize: String?

        public init(
            check: String,
            grouping: Datadog.CheckStatusWidgetDefinition.Grouping,
            description: String? = nil,
            group: String? = nil,
            groupBy: [String]? = nil,
            tags: [String]? = nil,
            time: Datadog.WidgetTime? = nil,
            title: String? = nil,
            titleAlign: Datadog.CheckStatusWidgetDefinition.TitleAlign? = nil,
            titleSize: String? = nil
        ) {
            self.check = check
            self.grouping = grouping
            self.description = description
            self.group = group
            self.groupBy = groupBy
            self.tags = tags
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.type = .checkStatus
        }

        private init(
            check: String,
            grouping: Datadog.CheckStatusWidgetDefinition.Grouping,
            type: Datadog.CheckStatusWidgetDefinition.TypeValue,
            description: String?,
            group: String?,
            groupBy: [String]?,
            tags: [String]?,
            time: Datadog.WidgetTime?,
            title: String?,
            titleAlign: Datadog.CheckStatusWidgetDefinition.TitleAlign?,
            titleSize: String?
        ) {
            self.check = check
            self.grouping = grouping
            self.type = type
            self.description = description
            self.group = group
            self.groupBy = groupBy
            self.tags = tags
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
        }
    }
}

extension Datadog.CheckStatusWidgetDefinition.Grouping {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "check": .check
            case "cluster": .cluster
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .check: "check"
        case .cluster: "cluster"
        case .other(let value): value
        }
    }
}

extension Datadog.CheckStatusWidgetDefinition.TitleAlign {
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

extension Datadog.CheckStatusWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CheckStatusWidgetDefinition {
    public enum Grouping: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case check
        case cluster
        case other(String)
    }
}

extension Datadog.CheckStatusWidgetDefinition {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.CheckStatusWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case checkStatus = "check_status"
    }
}
