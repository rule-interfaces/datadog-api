import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreeMapWidgetDefinition: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.TreeMapWidgetDefinition.ColorBy.user)
        public let colorBy: Datadog.TreeMapWidgetDefinition.ColorBy
        public var requests: [Datadog.TreeMapWidgetRequest]
        public let type: Datadog.TreeMapWidgetDefinition.TypeValue
        public var customLinks: [Datadog.WidgetCustomLink]?
        public var description: String?
        public var groupBy: Datadog.TreeMapWidgetDefinition.GroupBy?
        public var sizeBy: Datadog.TreeMapWidgetDefinition.SizeBy?
        public var time: Datadog.WidgetTime?
        public var title: String?

        public init(
            requests: [Datadog.TreeMapWidgetRequest],
            customLinks: [Datadog.WidgetCustomLink]? = nil,
            description: String? = nil,
            groupBy: Datadog.TreeMapWidgetDefinition.GroupBy? = nil,
            sizeBy: Datadog.TreeMapWidgetDefinition.SizeBy? = nil,
            time: Datadog.WidgetTime? = nil,
            title: String? = nil
        ) {
            self.requests = requests
            self.customLinks = customLinks
            self.description = description
            self.groupBy = groupBy
            self.sizeBy = sizeBy
            self.time = time
            self.title = title
            self.colorBy = .user
            self.type = .treemap
        }

        private init(
            colorBy: Datadog.TreeMapWidgetDefinition.ColorBy,
            requests: [Datadog.TreeMapWidgetRequest],
            type: Datadog.TreeMapWidgetDefinition.TypeValue,
            customLinks: [Datadog.WidgetCustomLink]?,
            description: String?,
            groupBy: Datadog.TreeMapWidgetDefinition.GroupBy?,
            sizeBy: Datadog.TreeMapWidgetDefinition.SizeBy?,
            time: Datadog.WidgetTime?,
            title: String?
        ) {
            self.colorBy = colorBy
            self.requests = requests
            self.type = type
            self.customLinks = customLinks
            self.description = description
            self.groupBy = groupBy
            self.sizeBy = sizeBy
            self.time = time
            self.title = title
        }
    }
}

extension Datadog.TreeMapWidgetDefinition.ColorBy {
    public var description: String { rawValue }
}

extension Datadog.TreeMapWidgetDefinition.GroupBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "family": .family
            case "process": .process
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .family: "family"
        case .process: "process"
        case .other(let value): value
        }
    }
}

extension Datadog.TreeMapWidgetDefinition.SizeBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pct_cpu": .pctCpu
            case "pct_mem": .pctMem
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pctCpu: "pct_cpu"
        case .pctMem: "pct_mem"
        case .other(let value): value
        }
    }
}

extension Datadog.TreeMapWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TreeMapWidgetDefinition {
    public enum ColorBy: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Datadog.TreeMapWidgetDefinition {
    public enum GroupBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case family
        case process
        case other(String)
    }
}

extension Datadog.TreeMapWidgetDefinition {
    public enum SizeBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pctCpu
        case pctMem
        case other(String)
    }
}

extension Datadog.TreeMapWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case treemap
    }
}
