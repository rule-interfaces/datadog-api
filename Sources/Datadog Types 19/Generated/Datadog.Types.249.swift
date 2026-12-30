public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeseriesAnomalyInvestigationTimeseriesRequest: Hashable, Sendable, JSON.Coded {
        public var formulas: [Datadog.TimeseriesAnomalyInvestigationFormula]
        public var from: Int64
        public var queries: [Datadog.TimeseriesAnomalyInvestigationMetricQuery]
        public var to: Int64
        public var interval: Int64?

        public init(formulas: [Datadog.TimeseriesAnomalyInvestigationFormula], from: Int64, queries: [Datadog.TimeseriesAnomalyInvestigationMetricQuery], to: Int64, interval: Int64? = nil) {
            self.formulas = formulas
            self.from = from
            self.queries = queries
            self.to = to
            self.interval = interval
        }
    }
}
