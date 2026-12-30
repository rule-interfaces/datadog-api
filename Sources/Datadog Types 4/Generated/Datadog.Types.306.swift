public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentationAnalyticsValue: Hashable, Sendable, JSON.Coded {
        public var metrics: JSON
        public var by: JSON?

        public init(metrics: JSON, by: JSON? = nil) {
            self.metrics = metrics
            self.by = by
        }
    }
}
