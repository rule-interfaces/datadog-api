public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_2
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DistributionWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var requests: [Datadog.DistributionWidgetRequest]
        public let type: Datadog.DistributionWidgetDefinition.TypeValue
        public var customLinks: [Datadog.WidgetCustomLink]?
        public var description: String?
        public var legendSize: String?
        public var markers: [Datadog.WidgetMarker]?
        public var showLegend: Bool?
        public var time: Datadog.WidgetTime?
        public var title: String?
        public var titleAlign: Datadog.DistributionWidgetDefinition.TitleAlign?
        public var titleSize: String?
        public var xaxis: Datadog.DistributionWidgetXAxis?
        public var yaxis: Datadog.DistributionWidgetYAxis?

        public init(
            requests: [Datadog.DistributionWidgetRequest],
            customLinks: [Datadog.WidgetCustomLink]? = nil,
            description: String? = nil,
            legendSize: String? = nil,
            markers: [Datadog.WidgetMarker]? = nil,
            showLegend: Bool? = nil,
            time: Datadog.WidgetTime? = nil,
            title: String? = nil,
            titleAlign: Datadog.DistributionWidgetDefinition.TitleAlign? = nil,
            titleSize: String? = nil,
            xaxis: Datadog.DistributionWidgetXAxis? = nil,
            yaxis: Datadog.DistributionWidgetYAxis? = nil
        ) {
            self.requests = requests
            self.customLinks = customLinks
            self.description = description
            self.legendSize = legendSize
            self.markers = markers
            self.showLegend = showLegend
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.xaxis = xaxis
            self.yaxis = yaxis
            self.type = .distribution
        }

        private init(
            requests: [Datadog.DistributionWidgetRequest],
            type: Datadog.DistributionWidgetDefinition.TypeValue,
            customLinks: [Datadog.WidgetCustomLink]?,
            description: String?,
            legendSize: String?,
            markers: [Datadog.WidgetMarker]?,
            showLegend: Bool?,
            time: Datadog.WidgetTime?,
            title: String?,
            titleAlign: Datadog.DistributionWidgetDefinition.TitleAlign?,
            titleSize: String?,
            xaxis: Datadog.DistributionWidgetXAxis?,
            yaxis: Datadog.DistributionWidgetYAxis?
        ) {
            self.requests = requests
            self.type = type
            self.customLinks = customLinks
            self.description = description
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

extension Datadog.DistributionWidgetDefinition.TitleAlign {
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

extension Datadog.DistributionWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DistributionWidgetDefinition {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.DistributionWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case distribution
    }
}
