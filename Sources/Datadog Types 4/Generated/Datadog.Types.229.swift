public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentationAnalyticsCompute: Hashable, Sendable, JSON.Coded {
        public var metric: String
        public var name: String?

        public init(metric: String, name: String? = nil) {
            self.metric = metric
            self.name = name
        }
    }
}
