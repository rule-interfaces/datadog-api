public import Datadog_Types_1
public import Datadog_Types_24
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScatterplotTableRequest: Hashable, Sendable, JSON.Coded {
        public var formulas: [Datadog.ScatterplotWidgetFormula]?
        public var queries: [Datadog.FormulaAndFunctionQueryDefinition]?
        public var responseFormat: Datadog.ScatterplotTableRequest.ResponseFormat?

        public init(
            formulas: [Datadog.ScatterplotWidgetFormula]? = nil,
            queries: [Datadog.FormulaAndFunctionQueryDefinition]? = nil,
            responseFormat: Datadog.ScatterplotTableRequest.ResponseFormat? = nil
        ) {
            self.formulas = formulas
            self.queries = queries
            self.responseFormat = responseFormat
        }
    }
}

extension Datadog.ScatterplotTableRequest.ResponseFormat {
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

extension Datadog.ScatterplotTableRequest {
    public enum ResponseFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timeseries
        case scalar
        case eventList
        case other(String)
    }
}
