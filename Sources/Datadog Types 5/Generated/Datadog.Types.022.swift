public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricTagAggregationRuleCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var metricNames: [String]
        public var ruleName: String

        public init(metricNames: [String], ruleName: String) {
            self.metricNames = metricNames
            self.ruleName = ruleName
        }
    }
}
