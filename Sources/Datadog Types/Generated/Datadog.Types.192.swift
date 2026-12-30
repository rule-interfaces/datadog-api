public import Datadog_Types_1
public import Datadog_Types_21
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostMapWidgetScalarRequest: Hashable, Sendable, JSON.Coded {
        public var formulas: [Datadog.HostMapWidgetFormula]
        public var queries: [Datadog.FormulaAndFunctionQueryDefinition]
        public let responseFormat: Datadog.HostMapWidgetScalarRequest.ResponseFormat

        public init(formulas: [Datadog.HostMapWidgetFormula], queries: [Datadog.FormulaAndFunctionQueryDefinition]) {
            self.formulas = formulas
            self.queries = queries
            self.responseFormat = .scalar
        }

        private init(formulas: [Datadog.HostMapWidgetFormula], queries: [Datadog.FormulaAndFunctionQueryDefinition], responseFormat: Datadog.HostMapWidgetScalarRequest.ResponseFormat) {
            self.formulas = formulas
            self.queries = queries
            self.responseFormat = responseFormat
        }
    }
}

extension Datadog.HostMapWidgetScalarRequest.ResponseFormat {
    public var description: String { rawValue }
}

extension Datadog.HostMapWidgetScalarRequest {
    public enum ResponseFormat: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scalar
    }
}
