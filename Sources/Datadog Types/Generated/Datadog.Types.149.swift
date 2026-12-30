public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_17
public import Datadog_Types_21
public import Datadog_Types_3
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HeatgridWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var requests: [Datadog.HeatgridWidgetRequest]
        public var sort: Datadog.HeatgridSort
        public let type: Datadog.HeatgridWidgetDefinition.TypeValue
        public var color: Datadog.HeatgridColorConfig?
        public var customLinks: [Datadog.WidgetCustomLink]?
        public var description: String?
        public var labelColumn: Datadog.HeatgridLabelColumn?
        public var legend: Datadog.HeatgridLegend?
        public var time: Datadog.WidgetTime?
        public var title: String?
        public var titleAlign: Datadog.HeatgridWidgetDefinition.TitleAlign?
        public var titleSize: String?

        public init(
            requests: [Datadog.HeatgridWidgetRequest],
            sort: Datadog.HeatgridSort,
            color: Datadog.HeatgridColorConfig? = nil,
            customLinks: [Datadog.WidgetCustomLink]? = nil,
            description: String? = nil,
            labelColumn: Datadog.HeatgridLabelColumn? = nil,
            legend: Datadog.HeatgridLegend? = nil,
            time: Datadog.WidgetTime? = nil,
            title: String? = nil,
            titleAlign: Datadog.HeatgridWidgetDefinition.TitleAlign? = nil,
            titleSize: String? = nil
        ) {
            self.requests = requests
            self.sort = sort
            self.color = color
            self.customLinks = customLinks
            self.description = description
            self.labelColumn = labelColumn
            self.legend = legend
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.type = .heatgrid
        }

        private init(
            requests: [Datadog.HeatgridWidgetRequest],
            sort: Datadog.HeatgridSort,
            type: Datadog.HeatgridWidgetDefinition.TypeValue,
            color: Datadog.HeatgridColorConfig?,
            customLinks: [Datadog.WidgetCustomLink]?,
            description: String?,
            labelColumn: Datadog.HeatgridLabelColumn?,
            legend: Datadog.HeatgridLegend?,
            time: Datadog.WidgetTime?,
            title: String?,
            titleAlign: Datadog.HeatgridWidgetDefinition.TitleAlign?,
            titleSize: String?
        ) {
            self.requests = requests
            self.sort = sort
            self.type = type
            self.color = color
            self.customLinks = customLinks
            self.description = description
            self.labelColumn = labelColumn
            self.legend = legend
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
        }
    }
}

extension Datadog.HeatgridWidgetDefinition.TitleAlign {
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

extension Datadog.HeatgridWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.HeatgridWidgetDefinition {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.HeatgridWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case heatgrid
    }
}
