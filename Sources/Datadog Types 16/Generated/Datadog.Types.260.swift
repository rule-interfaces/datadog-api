public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertGraphWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var alertId: String
        public let type: Datadog.AlertGraphWidgetDefinition.TypeValue
        public var vizType: Datadog.AlertGraphWidgetDefinition.VizType
        public var description: String?
        public var time: Datadog.WidgetTime?
        public var title: String?
        public var titleAlign: Datadog.AlertGraphWidgetDefinition.TitleAlign?
        public var titleSize: String?

        public init(
            alertId: String,
            vizType: Datadog.AlertGraphWidgetDefinition.VizType,
            description: String? = nil,
            time: Datadog.WidgetTime? = nil,
            title: String? = nil,
            titleAlign: Datadog.AlertGraphWidgetDefinition.TitleAlign? = nil,
            titleSize: String? = nil
        ) {
            self.alertId = alertId
            self.vizType = vizType
            self.description = description
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.type = .alertGraph
        }

        private init(
            alertId: String,
            type: Datadog.AlertGraphWidgetDefinition.TypeValue,
            vizType: Datadog.AlertGraphWidgetDefinition.VizType,
            description: String?,
            time: Datadog.WidgetTime?,
            title: String?,
            titleAlign: Datadog.AlertGraphWidgetDefinition.TitleAlign?,
            titleSize: String?
        ) {
            self.alertId = alertId
            self.type = type
            self.vizType = vizType
            self.description = description
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
        }
    }
}

extension Datadog.AlertGraphWidgetDefinition.TitleAlign {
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

extension Datadog.AlertGraphWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AlertGraphWidgetDefinition.VizType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "timeseries": .timeseries
            case "toplist": .toplist
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .timeseries: "timeseries"
        case .toplist: "toplist"
        case .other(let value): value
        }
    }
}

extension Datadog.AlertGraphWidgetDefinition {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.AlertGraphWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case alertGraph = "alert_graph"
    }
}

extension Datadog.AlertGraphWidgetDefinition {
    public enum VizType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timeseries
        case toplist
        case other(String)
    }
}
