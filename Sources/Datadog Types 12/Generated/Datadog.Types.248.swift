public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentationAnalyticsResult: Hashable, Sendable, JSON.Coded {
        public var values: [Datadog.LLMObsExperimentationAnalyticsValue]

        public init(values: [Datadog.LLMObsExperimentationAnalyticsValue]) {
            self.values = values
        }
    }
}
