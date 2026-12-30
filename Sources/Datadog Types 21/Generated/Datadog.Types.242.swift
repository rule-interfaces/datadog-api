public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_18
public import Datadog_Types_6
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PointPlotWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var requests: [Datadog.PointPlotWidgetRequest]
        public let type: Datadog.PointPlotWidgetDefinition.TypeValue
        public var customLinks: [Datadog.WidgetCustomLink]?
        public var description: String?
        public var legend: Datadog.PointPlotWidgetLegend?
        public var markers: [Datadog.WidgetMarker]?
        public var time: Datadog.WidgetTime?
        public var title: String?
        public var titleAlign: Datadog.PointPlotWidgetDefinition.TitleAlign?
        public var titleSize: String?
        public var yaxis: Datadog.WidgetAxis?

        public init(
            requests: [Datadog.PointPlotWidgetRequest],
            customLinks: [Datadog.WidgetCustomLink]? = nil,
            description: String? = nil,
            legend: Datadog.PointPlotWidgetLegend? = nil,
            markers: [Datadog.WidgetMarker]? = nil,
            time: Datadog.WidgetTime? = nil,
            title: String? = nil,
            titleAlign: Datadog.PointPlotWidgetDefinition.TitleAlign? = nil,
            titleSize: String? = nil,
            yaxis: Datadog.WidgetAxis? = nil
        ) {
            self.requests = requests
            self.customLinks = customLinks
            self.description = description
            self.legend = legend
            self.markers = markers
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.yaxis = yaxis
            self.type = .pointPlot
        }

        private init(
            requests: [Datadog.PointPlotWidgetRequest],
            type: Datadog.PointPlotWidgetDefinition.TypeValue,
            customLinks: [Datadog.WidgetCustomLink]?,
            description: String?,
            legend: Datadog.PointPlotWidgetLegend?,
            markers: [Datadog.WidgetMarker]?,
            time: Datadog.WidgetTime?,
            title: String?,
            titleAlign: Datadog.PointPlotWidgetDefinition.TitleAlign?,
            titleSize: String?,
            yaxis: Datadog.WidgetAxis?
        ) {
            self.requests = requests
            self.type = type
            self.customLinks = customLinks
            self.description = description
            self.legend = legend
            self.markers = markers
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.yaxis = yaxis
        }
    }
}

extension Datadog.PointPlotWidgetDefinition.TitleAlign {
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

extension Datadog.PointPlotWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PointPlotWidgetDefinition {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.PointPlotWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pointPlot = "point_plot"
    }
}
