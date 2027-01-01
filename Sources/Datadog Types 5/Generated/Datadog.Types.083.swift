public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricTagAggregationRuleDeploymentFailure: Hashable, Sendable, JSON.Coded {
        public var failedAgentCount: Int64
        public var failureMessage: String

        public init(failedAgentCount: Int64, failureMessage: String) {
            self.failedAgentCount = failedAgentCount
            self.failureMessage = failureMessage
        }
    }
}
