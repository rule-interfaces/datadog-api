public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_16
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BarChartWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var requests: [Datadog.BarChartWidgetRequest]
        public let type: Datadog.BarChartWidgetDefinition.TypeValue
        public var customLinks: [Datadog.WidgetCustomLink]?
        public var description: String?
        public var style: Datadog.BarChartWidgetStyle?
        public var time: Datadog.WidgetTime?
        public var title: String?
        public var titleAlign: Datadog.BarChartWidgetDefinition.TitleAlign?
        public var titleSize: String?

        public init(
            requests: [Datadog.BarChartWidgetRequest],
            customLinks: [Datadog.WidgetCustomLink]? = nil,
            description: String? = nil,
            style: Datadog.BarChartWidgetStyle? = nil,
            time: Datadog.WidgetTime? = nil,
            title: String? = nil,
            titleAlign: Datadog.BarChartWidgetDefinition.TitleAlign? = nil,
            titleSize: String? = nil
        ) {
            self.requests = requests
            self.customLinks = customLinks
            self.description = description
            self.style = style
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.type = .barChart
        }

        private init(
            requests: [Datadog.BarChartWidgetRequest],
            type: Datadog.BarChartWidgetDefinition.TypeValue,
            customLinks: [Datadog.WidgetCustomLink]?,
            description: String?,
            style: Datadog.BarChartWidgetStyle?,
            time: Datadog.WidgetTime?,
            title: String?,
            titleAlign: Datadog.BarChartWidgetDefinition.TitleAlign?,
            titleSize: String?
        ) {
            self.requests = requests
            self.type = type
            self.customLinks = customLinks
            self.description = description
            self.style = style
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
        }
    }
}

extension Datadog.BarChartWidgetDefinition.TitleAlign {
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

extension Datadog.BarChartWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.BarChartWidgetDefinition {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.BarChartWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case barChart = "bar_chart"
    }
}
