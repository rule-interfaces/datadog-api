public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsFunnelWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var requests: [Datadog.ProductAnalyticsFunnelRequest]
        public let type: Datadog.ProductAnalyticsFunnelWidgetDefinition.TypeValue
        public var description: String?
        public var groupedDisplay: Datadog.ProductAnalyticsFunnelWidgetDefinition.GroupedDisplay?
        public var time: Datadog.WidgetTime?
        public var title: String?
        public var titleAlign: Datadog.ProductAnalyticsFunnelWidgetDefinition.TitleAlign?
        public var titleSize: String?

        public init(
            requests: [Datadog.ProductAnalyticsFunnelRequest],
            description: String? = nil,
            groupedDisplay: Datadog.ProductAnalyticsFunnelWidgetDefinition.GroupedDisplay? = nil,
            time: Datadog.WidgetTime? = nil,
            title: String? = nil,
            titleAlign: Datadog.ProductAnalyticsFunnelWidgetDefinition.TitleAlign? = nil,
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
            requests: [Datadog.ProductAnalyticsFunnelRequest],
            type: Datadog.ProductAnalyticsFunnelWidgetDefinition.TypeValue,
            description: String?,
            groupedDisplay: Datadog.ProductAnalyticsFunnelWidgetDefinition.GroupedDisplay?,
            time: Datadog.WidgetTime?,
            title: String?,
            titleAlign: Datadog.ProductAnalyticsFunnelWidgetDefinition.TitleAlign?,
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

extension Datadog.ProductAnalyticsFunnelWidgetDefinition.GroupedDisplay {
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

extension Datadog.ProductAnalyticsFunnelWidgetDefinition.TitleAlign {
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

extension Datadog.ProductAnalyticsFunnelWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ProductAnalyticsFunnelWidgetDefinition {
    public enum GroupedDisplay: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stacked
        case sideBySide
        case other(String)
    }
}

extension Datadog.ProductAnalyticsFunnelWidgetDefinition {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.ProductAnalyticsFunnelWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case funnel
    }
}
