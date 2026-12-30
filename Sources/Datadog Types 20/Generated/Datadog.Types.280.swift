public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunnelWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var requests: [Datadog.FunnelWidgetRequest]
        public let type: Datadog.FunnelWidgetDefinition.TypeValue
        public var description: String?
        public var groupedDisplay: Datadog.FunnelWidgetDefinition.GroupedDisplay?
        public var time: Datadog.WidgetTime?
        public var title: String?
        public var titleAlign: Datadog.FunnelWidgetDefinition.TitleAlign?
        public var titleSize: String?

        public init(
            requests: [Datadog.FunnelWidgetRequest],
            description: String? = nil,
            groupedDisplay: Datadog.FunnelWidgetDefinition.GroupedDisplay? = nil,
            time: Datadog.WidgetTime? = nil,
            title: String? = nil,
            titleAlign: Datadog.FunnelWidgetDefinition.TitleAlign? = nil,
            titleSize: String? = nil
        ) {
            self.requests = requests
            self.description = description
            self.groupedDisplay = groupedDisplay
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.type = .funnel
        }

        private init(
            requests: [Datadog.FunnelWidgetRequest],
            type: Datadog.FunnelWidgetDefinition.TypeValue,
            description: String?,
            groupedDisplay: Datadog.FunnelWidgetDefinition.GroupedDisplay?,
            time: Datadog.WidgetTime?,
            title: String?,
            titleAlign: Datadog.FunnelWidgetDefinition.TitleAlign?,
            titleSize: String?
        ) {
            self.requests = requests
            self.type = type
            self.description = description
            self.groupedDisplay = groupedDisplay
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
        }
    }
}

extension Datadog.FunnelWidgetDefinition.GroupedDisplay {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "stacked": .stacked
            case "side_by_side": .sideBySide
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stacked: "stacked"
        case .sideBySide: "side_by_side"
        case .other(let value): value
        }
    }
}

extension Datadog.FunnelWidgetDefinition.TitleAlign {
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

extension Datadog.FunnelWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FunnelWidgetDefinition {
    public enum GroupedDisplay: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stacked
        case sideBySide
        case other(String)
    }
}

extension Datadog.FunnelWidgetDefinition {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.FunnelWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case funnel
    }
}
