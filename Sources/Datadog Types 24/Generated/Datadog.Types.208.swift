public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeseriesFormulaRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var from: Int64
        public var queries: [Datadog.TimeseriesQuery]
        public var to: Int64
        public var formulas: [Datadog.QueryFormula]?
        public var interval: Int64?

        public init(from: Int64, queries: [Datadog.TimeseriesQuery], to: Int64, formulas: [Datadog.QueryFormula]? = nil, interval: Int64? = nil) {
            self.from = from
            self.queries = queries
            self.to = to
            self.formulas = formulas
            self.interval = interval
        }
    }
}
