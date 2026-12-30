public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricTagAggregationRuleUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var metricsToAdd: [String]?
        public var metricsToRemove: [String]?
        public var ruleName: String?

        public init(metricsToAdd: [String]? = nil, metricsToRemove: [String]? = nil, ruleName: String? = nil) {
            self.metricsToAdd = metricsToAdd
            self.metricsToRemove = metricsToRemove
            self.ruleName = ruleName
        }
    }
}
