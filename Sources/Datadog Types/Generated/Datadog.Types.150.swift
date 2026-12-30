public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_3
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HeatMapWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var requests: [Datadog.HeatMapWidgetRequest]
        public let type: Datadog.HeatMapWidgetDefinition.TypeValue
        public var customLinks: [Datadog.WidgetCustomLink]?
        public var description: String?
        public var events: [Datadog.WidgetEvent]?
        public var legendSize: String?
        public var markers: [Datadog.WidgetMarker]?
        public var showLegend: Bool?
        public var time: Datadog.WidgetTime?
        public var title: String?
        public var titleAlign: Datadog.HeatMapWidgetDefinition.TitleAlign?
        public var titleSize: String?
        public var xaxis: Datadog.HeatMapWidgetXAxis?
        public var yaxis: Datadog.WidgetAxis?

        public init(
            requests: [Datadog.HeatMapWidgetRequest],
            customLinks: [Datadog.WidgetCustomLink]? = nil,
            description: String? = nil,
            events: [Datadog.WidgetEvent]? = nil,
            legendSize: String? = nil,
            markers: [Datadog.WidgetMarker]? = nil,
            showLegend: Bool? = nil,
            time: Datadog.WidgetTime? = nil,
            title: String? = nil,
            titleAlign: Datadog.HeatMapWidgetDefinition.TitleAlign? = nil,
            titleSize: String? = nil,
            xaxis: Datadog.HeatMapWidgetXAxis? = nil,
            yaxis: Datadog.WidgetAxis? = nil
        ) {
            self.requests = requests
            self.customLinks = customLinks
            self.description = description
            self.events = events
            self.legendSize = legendSize
            self.markers = markers
            self.showLegend = showLegend
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.xaxis = xaxis
            self.yaxis = yaxis
            self.type = .heatmap
        }

        private init(
            requests: [Datadog.HeatMapWidgetRequest],
            type: Datadog.HeatMapWidgetDefinition.TypeValue,
            customLinks: [Datadog.WidgetCustomLink]?,
            description: String?,
            events: [Datadog.WidgetEvent]?,
            legendSize: String?,
            markers: [Datadog.WidgetMarker]?,
            showLegend: Bool?,
            time: Datadog.WidgetTime?,
            title: String?,
            titleAlign: Datadog.HeatMapWidgetDefinition.TitleAlign?,
            titleSize: String?,
            xaxis: Datadog.HeatMapWidgetXAxis?,
            yaxis: Datadog.WidgetAxis?
        ) {
            self.requests = requests
            self.type = type
            self.customLinks = customLinks
            self.description = description
            self.events = events
            self.legendSize = legendSize
            self.markers = markers
            self.showLegend = showLegend
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.xaxis = xaxis
            self.yaxis = yaxis
        }
    }
}

extension Datadog.HeatMapWidgetDefinition.TitleAlign {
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

extension Datadog.HeatMapWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.HeatMapWidgetDefinition {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.HeatMapWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case heatmap
    }
}
