public import Datadog_Types_1
public import Datadog_Types_21
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HeatgridWidgetRequest: Hashable, Sendable, JSON.Coded {
        public var queries: [Datadog.FormulaAndFunctionQueryDefinition]
        public let responseFormat: Datadog.HeatgridWidgetRequest.ResponseFormat
        public var formulas: [Datadog.HeatgridWidgetFormula]?

        public init(queries: [Datadog.FormulaAndFunctionQueryDefinition], formulas: [Datadog.HeatgridWidgetFormula]? = nil) {
            self.queries = queries
            self.formulas = formulas
            self.responseFormat = .timeseries
        }

        private init(queries: [Datadog.FormulaAndFunctionQueryDefinition], responseFormat: Datadog.HeatgridWidgetRequest.ResponseFormat, formulas: [Datadog.HeatgridWidgetFormula]?) {
            self.queries = queries
            self.responseFormat = responseFormat
            self.formulas = formulas
        }
    }
}

extension Datadog.HeatgridWidgetRequest.ResponseFormat {
    public var description: String { rawValue }
}

extension Datadog.HeatgridWidgetRequest {
    public enum ResponseFormat: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case timeseries
    }
}
