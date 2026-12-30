public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var type: Datadog.WidgetDefinition.TypeValue
        @Rest
        public var additional: [String: JSON]

        public init(title: String, type: Datadog.WidgetDefinition.TypeValue, additional: [String: JSON] = [:]) {
            self.title = title
            self.type = type
            self.additional = additional
        }
    }
}

extension Datadog.WidgetDefinition.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bar_chart": .barChart
            case "change": .change
            case "cloud_cost_summary": .cloudCostSummary
            case "cohort": .cohort
            case "funnel": .funnel
            case "geomap": .geomap
            case "list_stream": .listStream
            case "query_table": .queryTable
            case "query_value": .queryValue
            case "retention_curve": .retentionCurve
            case "sankey": .sankey
            case "sunburst": .sunburst
            case "timeseries": .timeseries
            case "toplist": .toplist
            case "treemap": .treemap
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .barChart: "bar_chart"
        case .change: "change"
        case .cloudCostSummary: "cloud_cost_summary"
        case .cohort: "cohort"
        case .funnel: "funnel"
        case .geomap: "geomap"
        case .listStream: "list_stream"
        case .queryTable: "query_table"
        case .queryValue: "query_value"
        case .retentionCurve: "retention_curve"
        case .sankey: "sankey"
        case .sunburst: "sunburst"
        case .timeseries: "timeseries"
        case .toplist: "toplist"
        case .treemap: "treemap"
        case .other(let value): value
        }
    }
}

extension Datadog.WidgetDefinition {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case barChart
        case change
        case cloudCostSummary
        case cohort
        case funnel
        case geomap
        case listStream
        case queryTable
        case queryValue
        case retentionCurve
        case sankey
        case sunburst
        case timeseries
        case toplist
        case treemap
        case other(String)
    }
}
