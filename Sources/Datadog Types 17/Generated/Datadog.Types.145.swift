public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentationAnalyticsDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var aggregate: Datadog.LLMObsExperimentationAnalyticsAggregate

        public init(aggregate: Datadog.LLMObsExperimentationAnalyticsAggregate) {
            self.aggregate = aggregate
        }
    }
}
