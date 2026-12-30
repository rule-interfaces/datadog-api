public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricServerFilteringRuleMutationResult: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MetricFilteringRuleMutationAttributes
        public var id: String
        public let type: Datadog.MetricServerFilteringRuleMutationResult.TypeValue

        public init(attributes: Datadog.MetricFilteringRuleMutationAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .metricServerFilteringRules
        }

        private init(attributes: Datadog.MetricFilteringRuleMutationAttributes, id: String, type: Datadog.MetricServerFilteringRuleMutationResult.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.MetricServerFilteringRuleMutationResult.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MetricServerFilteringRuleMutationResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metricServerFilteringRules = "metric_server_filtering_rules"
    }
}
