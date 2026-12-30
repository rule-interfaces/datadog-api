public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricAgentFilteringRuleMutationResult: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MetricFilteringRuleMutationAttributes
        public var id: String
        public let type: Datadog.MetricAgentFilteringRuleMutationResult.TypeValue

        public init(attributes: Datadog.MetricFilteringRuleMutationAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .metricAgentFilteringRules
        }

        private init(attributes: Datadog.MetricFilteringRuleMutationAttributes, id: String, type: Datadog.MetricAgentFilteringRuleMutationResult.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.MetricAgentFilteringRuleMutationResult.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MetricAgentFilteringRuleMutationResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metricAgentFilteringRules = "metric_agent_filtering_rules"
    }
}
