public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricAgentFilteringRuleMutationResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MetricAgentFilteringRuleMutationResult

        public init(data: Datadog.MetricAgentFilteringRuleMutationResult) {
            self.data = data
        }
    }
}
