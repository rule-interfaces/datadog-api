public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeseriesAnomalyInvestigationResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var results: [Datadog.TimeseriesAnomalyInvestigationResult]

        public init(results: [Datadog.TimeseriesAnomalyInvestigationResult]) {
            self.results = results
        }
    }
}
