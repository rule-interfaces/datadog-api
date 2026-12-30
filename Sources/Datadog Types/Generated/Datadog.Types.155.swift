public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScatterPlotWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var requests: Datadog.ScatterPlotWidgetDefinitionRequests
        public let type: Datadog.ScatterPlotWidgetDefinition.TypeValue
        public var colorByGroups: [String]?
        public var customLinks: [Datadog.WidgetCustomLink]?
        public var description: String?
        public var palette: String?
        public var time: Datadog.WidgetTime?
        public var title: String?
        public var titleAlign: Datadog.ScatterPlotWidgetDefinition.TitleAlign?
        public var titleSize: String?
        public var xaxis: Datadog.WidgetAxis?
        public var yaxis: Datadog.WidgetAxis?

        @inline(never)
        public init(
            requests: Datadog.ScatterPlotWidgetDefinitionRequests,
            colorByGroups: [String]? = nil,
            customLinks: [Datadog.WidgetCustomLink]? = nil,
            description: String? = nil,
            palette: String? = nil,
            time: Datadog.WidgetTime? = nil,
            title: String? = nil,
            titleAlign: Datadog.ScatterPlotWidgetDefinition.TitleAlign? = nil,
            titleSize: String? = nil,
            xaxis: Datadog.WidgetAxis? = nil,
            yaxis: Datadog.WidgetAxis? = nil
        ) {
            self.requests = requests
            self.colorByGroups = colorByGroups
            self.customLinks = customLinks
            self.description = description
            self.palette = palette
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.xaxis = xaxis
            self.yaxis = yaxis
            self.type = .scatterplot
        }

        private init(
            requests: Datadog.ScatterPlotWidgetDefinitionRequests,
            type: Datadog.ScatterPlotWidgetDefinition.TypeValue,
            colorByGroups: [String]?,
            customLinks: [Datadog.WidgetCustomLink]?,
            description: String?,
            palette: String?,
            time: Datadog.WidgetTime?,
            title: String?,
            titleAlign: Datadog.ScatterPlotWidgetDefinition.TitleAlign?,
            titleSize: String?,
            xaxis: Datadog.WidgetAxis?,
            yaxis: Datadog.WidgetAxis?
        ) {
            self.requests = requests
            self.type = type
            self.colorByGroups = colorByGroups
            self.customLinks = customLinks
            self.description = description
            self.palette = palette
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.xaxis = xaxis
            self.yaxis = yaxis
        }
    }
}

extension Datadog.ScatterPlotWidgetDefinition.TitleAlign {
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

extension Datadog.ScatterPlotWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ScatterPlotWidgetDefinition {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.ScatterPlotWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scatterplot
    }
}
