public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_22
public import Datadog_Types_24
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreeMapWidgetRequest: Hashable, Sendable, JSON.Coded {
        public var formulas: [Datadog.WidgetFormula]?
        public var q: String?
        public var queries: [Datadog.FormulaAndFunctionQueryDefinition]?
        public var responseFormat: Datadog.TreeMapWidgetRequest.ResponseFormat?
        public var sort: Datadog.WidgetSortBy?
        public var style: Datadog.WidgetRequestStyle?

        public init(
            formulas: [Datadog.WidgetFormula]? = nil,
            q: String? = nil,
            queries: [Datadog.FormulaAndFunctionQueryDefinition]? = nil,
            responseFormat: Datadog.TreeMapWidgetRequest.ResponseFormat? = nil,
            sort: Datadog.WidgetSortBy? = nil,
            style: Datadog.WidgetRequestStyle? = nil
        ) {
            self.formulas = formulas
            self.q = q
            self.queries = queries
            self.responseFormat = responseFormat
            self.sort = sort
            self.style = style
        }
    }
}

extension Datadog.TreeMapWidgetRequest.ResponseFormat {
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

extension Datadog.TreeMapWidgetRequest {
    public enum ResponseFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timeseries
        case scalar
        case eventList
        case other(String)
    }
}
