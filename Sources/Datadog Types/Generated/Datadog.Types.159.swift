public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeseriesWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var requests: [Datadog.TimeseriesWidgetRequest]
        public let type: Datadog.TimeseriesWidgetDefinition.TypeValue
        public var customLinks: [Datadog.WidgetCustomLink]?
        public var description: String?
        public var events: [Datadog.WidgetEvent]?
        public var legendColumns: [Datadog.TimeseriesWidgetDefinition.LegendColumns]?
        public var legendLayout: Datadog.TimeseriesWidgetDefinition.LegendLayout?
        public var legendSize: String?
        public var markers: [Datadog.WidgetMarker]?
        public var rightYaxis: Datadog.WidgetAxis?
        public var showLegend: Bool?
        public var time: Datadog.WidgetTime?
        public var title: String?
        public var titleAlign: Datadog.TimeseriesWidgetDefinition.TitleAlign?
        public var titleSize: String?
        public var yaxis: Datadog.WidgetAxis?

        public init(
            requests: [Datadog.TimeseriesWidgetRequest],
            customLinks: [Datadog.WidgetCustomLink]? = nil,
            description: String? = nil,
            events: [Datadog.WidgetEvent]? = nil,
            legendColumns: [Datadog.TimeseriesWidgetDefinition.LegendColumns]? = nil,
            legendLayout: Datadog.TimeseriesWidgetDefinition.LegendLayout? = nil,
            legendSize: String? = nil,
            markers: [Datadog.WidgetMarker]? = nil,
            rightYaxis: Datadog.WidgetAxis? = nil,
            showLegend: Bool? = nil,
            time: Datadog.WidgetTime? = nil,
            title: String? = nil,
            titleAlign: Datadog.TimeseriesWidgetDefinition.TitleAlign? = nil,
            titleSize: String? = nil,
            yaxis: Datadog.WidgetAxis? = nil
        ) {
            self.requests = requests
            self.customLinks = customLinks
            self.description = description
            self.events = events
            self.legendColumns = legendColumns
            self.legendLayout = legendLayout
            self.legendSize = legendSize
            self.markers = markers
            self.rightYaxis = rightYaxis
            self.showLegend = showLegend
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.yaxis = yaxis
            self.type = .timeseries
        }

        private init(
            requests: [Datadog.TimeseriesWidgetRequest],
            type: Datadog.TimeseriesWidgetDefinition.TypeValue,
            customLinks: [Datadog.WidgetCustomLink]?,
            description: String?,
            events: [Datadog.WidgetEvent]?,
            legendColumns: [Datadog.TimeseriesWidgetDefinition.LegendColumns]?,
            legendLayout: Datadog.TimeseriesWidgetDefinition.LegendLayout?,
            legendSize: String?,
            markers: [Datadog.WidgetMarker]?,
            rightYaxis: Datadog.WidgetAxis?,
            showLegend: Bool?,
            time: Datadog.WidgetTime?,
            title: String?,
            titleAlign: Datadog.TimeseriesWidgetDefinition.TitleAlign?,
            titleSize: String?,
            yaxis: Datadog.WidgetAxis?
        ) {
            self.requests = requests
            self.type = type
            self.customLinks = customLinks
            self.description = description
            self.events = events
            self.legendColumns = legendColumns
            self.legendLayout = legendLayout
            self.legendSize = legendSize
            self.markers = markers
            self.rightYaxis = rightYaxis
            self.showLegend = showLegend
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.yaxis = yaxis
        }
    }
}

extension Datadog.TimeseriesWidgetDefinition.LegendColumns {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "value": .value
            case "avg": .avg
            case "sum": .sum
            case "min": .min
            case "max": .max
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .value: "value"
        case .avg: "avg"
        case .sum: "sum"
        case .min: "min"
        case .max: "max"
        case .other(let value): value
        }
    }
}

extension Datadog.TimeseriesWidgetDefinition.LegendLayout {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "horizontal": .horizontal
            case "vertical": .vertical
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .horizontal: "horizontal"
        case .vertical: "vertical"
        case .other(let value): value
        }
    }
}

extension Datadog.TimeseriesWidgetDefinition.TitleAlign {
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

extension Datadog.TimeseriesWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TimeseriesWidgetDefinition {
    public enum LegendColumns: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case value
        case avg
        case sum
        case min
        case max
        case other(String)
    }
}

extension Datadog.TimeseriesWidgetDefinition {
    public enum LegendLayout: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case horizontal
        case vertical
        case other(String)
    }
}

extension Datadog.TimeseriesWidgetDefinition {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.TimeseriesWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case timeseries
    }
}
