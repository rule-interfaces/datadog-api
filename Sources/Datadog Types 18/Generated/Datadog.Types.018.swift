public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricAgentFilteringRuleCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MetricAgentFilteringRuleCreateAttributes
        public let type: Datadog.MetricAgentFilteringRuleCreateData.TypeValue

        public init(attributes: Datadog.MetricAgentFilteringRuleCreateAttributes) {
            self.attributes = attributes
            self.type = .metricAgentFilteringRules
        }

        private init(attributes: Datadog.MetricAgentFilteringRuleCreateAttributes, type: Datadog.MetricAgentFilteringRuleCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.MetricAgentFilteringRuleCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MetricAgentFilteringRuleCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metricAgentFilteringRules = "metric_agent_filtering_rules"
    }
}
