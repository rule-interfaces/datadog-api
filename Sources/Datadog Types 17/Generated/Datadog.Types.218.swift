public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentationAnalyticsDataAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var hitCount: Int64
        public var result: Datadog.LLMObsExperimentationAnalyticsResult

        public init(hitCount: Int64, result: Datadog.LLMObsExperimentationAnalyticsResult) {
            self.hitCount = hitCount
            self.result = result
        }
    }
}
