public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricAgentFilteringRuleUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MetricAgentFilteringRuleUpdateAttributes
        public var id: String
        public let type: Datadog.MetricAgentFilteringRuleUpdateData.TypeValue

        public init(attributes: Datadog.MetricAgentFilteringRuleUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .metricAgentFilteringRules
        }

        private init(attributes: Datadog.MetricAgentFilteringRuleUpdateAttributes, id: String, type: Datadog.MetricAgentFilteringRuleUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.MetricAgentFilteringRuleUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MetricAgentFilteringRuleUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metricAgentFilteringRules = "metric_agent_filtering_rules"
    }
}
