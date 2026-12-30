public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_17
public import Datadog_Types_19
public import Datadog_Types_20
public import Datadog_Types_22
public import Datadog_Types_24
public import Datadog_Types_3
public import Datadog_Types_4
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeomapWidgetRequest: Hashable, Sendable, JSON.Coded {
        public var columns: [Datadog.ListStreamColumn]?
        public var conditionalFormats: [Datadog.WidgetConditionalFormat]?
        public var formulas: [Datadog.WidgetFormula]?
        public var logQuery: Datadog.LogQueryDefinition?
        public var q: String?
        public var queries: [Datadog.FormulaAndFunctionQueryDefinition]?
        public var query: Datadog.ListStreamQuery?
        public var responseFormat: Datadog.GeomapWidgetRequest.ResponseFormat?
        public var rumQuery: Datadog.LogQueryDefinition?
        public var securityQuery: Datadog.LogQueryDefinition?
        public var sort: Datadog.WidgetSortBy?
        public var style: Datadog.GeomapWidgetRequestStyle?
        public var textFormats: [Datadog.TableWidgetTextFormatRule]?

        @inline(never)
        public init(
            columns: [Datadog.ListStreamColumn]? = nil,
            conditionalFormats: [Datadog.WidgetConditionalFormat]? = nil,
            formulas: [Datadog.WidgetFormula]? = nil,
            logQuery: Datadog.LogQueryDefinition? = nil,
            q: String? = nil,
            queries: [Datadog.FormulaAndFunctionQueryDefinition]? = nil,
            query: Datadog.ListStreamQuery? = nil,
            responseFormat: Datadog.GeomapWidgetRequest.ResponseFormat? = nil,
            rumQuery: Datadog.LogQueryDefinition? = nil,
            securityQuery: Datadog.LogQueryDefinition? = nil,
            sort: Datadog.WidgetSortBy? = nil,
            style: Datadog.GeomapWidgetRequestStyle? = nil,
            textFormats: [Datadog.TableWidgetTextFormatRule]? = nil
        ) {
            self.columns = columns
            self.conditionalFormats = conditionalFormats
            self.formulas = formulas
            self.logQuery = logQuery
            self.q = q
            self.queries = queries
            self.query = query
            self.responseFormat = responseFormat
            self.rumQuery = rumQuery
            self.securityQuery = securityQuery
            self.sort = sort
            self.style = style
            self.textFormats = textFormats
        }
    }
}

extension Datadog.GeomapWidgetRequest.ResponseFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "timeseries": .timeseries
            case "scalar": .scalar
            case "event_list": .eventList
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .timeseries: "timeseries"
        case .scalar: "scalar"
        case .eventList: "event_list"
        case .other(let value): value
        }
    }
}

extension Datadog.GeomapWidgetRequest {
    public enum ResponseFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timeseries
        case scalar
        case eventList
        case other(String)
    }
}
