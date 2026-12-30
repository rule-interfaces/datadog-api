public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryValueWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var requests: [Datadog.QueryValueWidgetRequest]
        public let type: Datadog.QueryValueWidgetDefinition.TypeValue
        public var autoscale: Bool?
        public var customLinks: [Datadog.WidgetCustomLink]?
        public var customUnit: String?
        public var description: String?
        public var precision: Int64?
        public var textAlign: Datadog.QueryValueWidgetDefinition.TextAlign?
        public var time: Datadog.WidgetTime?
        public var timeseriesBackground: Datadog.TimeseriesBackground?
        public var title: String?
        public var titleAlign: Datadog.QueryValueWidgetDefinition.TitleAlign?
        public var titleSize: String?

        public init(
            requests: [Datadog.QueryValueWidgetRequest],
            autoscale: Bool? = nil,
            customLinks: [Datadog.WidgetCustomLink]? = nil,
            customUnit: String? = nil,
            description: String? = nil,
            precision: Int64? = nil,
            textAlign: Datadog.QueryValueWidgetDefinition.TextAlign? = nil,
            time: Datadog.WidgetTime? = nil,
            timeseriesBackground: Datadog.TimeseriesBackground? = nil,
            title: String? = nil,
            titleAlign: Datadog.QueryValueWidgetDefinition.TitleAlign? = nil,
            titleSize: String? = nil
        ) {
            self.requests = requests
            self.autoscale = autoscale
            self.customLinks = customLinks
            self.customUnit = customUnit
            self.description = description
            self.precision = precision
            self.textAlign = textAlign
            self.time = time
            self.timeseriesBackground = timeseriesBackground
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.type = .queryValue
        }

        private init(
            requests: [Datadog.QueryValueWidgetRequest],
            type: Datadog.QueryValueWidgetDefinition.TypeValue,
            autoscale: Bool?,
            customLinks: [Datadog.WidgetCustomLink]?,
            customUnit: String?,
            description: String?,
            precision: Int64?,
            textAlign: Datadog.QueryValueWidgetDefinition.TextAlign?,
            time: Datadog.WidgetTime?,
            timeseriesBackground: Datadog.TimeseriesBackground?,
            title: String?,
            titleAlign: Datadog.QueryValueWidgetDefinition.TitleAlign?,
            titleSize: String?
        ) {
            self.requests = requests
            self.type = type
            self.autoscale = autoscale
            self.customLinks = customLinks
            self.customUnit = customUnit
            self.description = description
            self.precision = precision
            self.textAlign = textAlign
            self.time = time
            self.timeseriesBackground = timeseriesBackground
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
        }
    }
}

extension Datadog.QueryValueWidgetDefinition.TextAlign {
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

extension Datadog.QueryValueWidgetDefinition.TitleAlign {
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

extension Datadog.QueryValueWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.QueryValueWidgetDefinition {
    public enum TextAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.QueryValueWidgetDefinition {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.QueryValueWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queryValue = "query_value"
    }
}
