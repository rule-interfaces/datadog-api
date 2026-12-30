public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_20
public import Datadog_Types_22
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopologyRequestCustom: Hashable, Sendable, JSON.Coded {
        public var projection: Datadog.TopologyRequestCustomProjection
        public var queries: [Datadog.FormulaAndFunctionQueryDefinition]
        public let responseFormat: Datadog.TopologyRequestCustom.ResponseFormat
        public var formulas: [Datadog.WidgetFormula]?
        public var sort: Datadog.WidgetSortBy?

        public init(
            projection: Datadog.TopologyRequestCustomProjection,
            queries: [Datadog.FormulaAndFunctionQueryDefinition],
            formulas: [Datadog.WidgetFormula]? = nil,
            sort: Datadog.WidgetSortBy? = nil
        ) {
            self.projection = projection
            self.queries = queries
            self.formulas = formulas
            self.sort = sort
            self.responseFormat = .scalar
        }

        private init(
            projection: Datadog.TopologyRequestCustomProjection,
            queries: [Datadog.FormulaAndFunctionQueryDefinition],
            responseFormat: Datadog.TopologyRequestCustom.ResponseFormat,
            formulas: [Datadog.WidgetFormula]?,
            sort: Datadog.WidgetSortBy?
        ) {
            self.projection = projection
            self.queries = queries
            self.responseFormat = responseFormat
            self.formulas = formulas
            self.sort = sort
        }
    }
}

extension Datadog.TopologyRequestCustom.ResponseFormat {
    public var description: String { rawValue }
}

extension Datadog.TopologyRequestCustom {
    public enum ResponseFormat: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scalar
    }
}
