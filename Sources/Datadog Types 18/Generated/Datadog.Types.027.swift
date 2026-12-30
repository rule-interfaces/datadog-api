public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricServerFilteringRuleMutationResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MetricServerFilteringRuleMutationResult

        public init(data: Datadog.MetricServerFilteringRuleMutationResult) {
            self.data = data
        }
    }
}
