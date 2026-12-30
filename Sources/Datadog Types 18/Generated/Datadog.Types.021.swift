public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricAgentFilteringRuleReplaceData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MetricAgentFilteringRuleReplaceAttributes
        public var id: String
        public let type: Datadog.MetricAgentFilteringRuleReplaceData.TypeValue

        public init(attributes: Datadog.MetricAgentFilteringRuleReplaceAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .metricAgentFilteringRules
        }

        private init(attributes: Datadog.MetricAgentFilteringRuleReplaceAttributes, id: String, type: Datadog.MetricAgentFilteringRuleReplaceData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.MetricAgentFilteringRuleReplaceData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MetricAgentFilteringRuleReplaceData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metricAgentFilteringRules = "metric_agent_filtering_rules"
    }
}
