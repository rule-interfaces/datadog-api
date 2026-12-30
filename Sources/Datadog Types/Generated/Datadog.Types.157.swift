public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SunburstWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var requests: [Datadog.SunburstWidgetRequest]
        public let type: Datadog.SunburstWidgetDefinition.TypeValue
        public var customLinks: [Datadog.WidgetCustomLink]?
        public var description: String?
        public var hideTotal: Bool?
        public var legend: Datadog.SunburstWidgetLegend?
        public var time: Datadog.WidgetTime?
        public var title: String?
        public var titleAlign: Datadog.SunburstWidgetDefinition.TitleAlign?
        public var titleSize: String?

        public init(
            requests: [Datadog.SunburstWidgetRequest],
            customLinks: [Datadog.WidgetCustomLink]? = nil,
            description: String? = nil,
            hideTotal: Bool? = nil,
            legend: Datadog.SunburstWidgetLegend? = nil,
            time: Datadog.WidgetTime? = nil,
            title: String? = nil,
            titleAlign: Datadog.SunburstWidgetDefinition.TitleAlign? = nil,
            titleSize: String? = nil
        ) {
            self.requests = requests
            self.customLinks = customLinks
            self.description = description
            self.hideTotal = hideTotal
            self.legend = legend
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.type = .sunburst
        }

        private init(
            requests: [Datadog.SunburstWidgetRequest],
            type: Datadog.SunburstWidgetDefinition.TypeValue,
            customLinks: [Datadog.WidgetCustomLink]?,
            description: String?,
            hideTotal: Bool?,
            legend: Datadog.SunburstWidgetLegend?,
            time: Datadog.WidgetTime?,
            title: String?,
            titleAlign: Datadog.SunburstWidgetDefinition.TitleAlign?,
            titleSize: String?
        ) {
            self.requests = requests
            self.type = type
            self.customLinks = customLinks
            self.description = description
            self.hideTotal = hideTotal
            self.legend = legend
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
        }
    }
}

extension Datadog.SunburstWidgetDefinition.TitleAlign {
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

extension Datadog.SunburstWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SunburstWidgetDefinition {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.SunburstWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sunburst
    }
}
