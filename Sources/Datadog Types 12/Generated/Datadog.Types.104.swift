public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricAgentFilteringRuleSummary: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MetricAgentFilteringRuleSummaryAttributes
        public var id: String
        public var links: Datadog.MetricFilteringRuleLinks
        public let type: Datadog.MetricAgentFilteringRuleSummary.TypeValue

        public init(attributes: Datadog.MetricAgentFilteringRuleSummaryAttributes, id: String, links: Datadog.MetricFilteringRuleLinks) {
            self.attributes = attributes
            self.id = id
            self.links = links
            self.type = .metricAgentFilteringRules
        }

        private init(attributes: Datadog.MetricAgentFilteringRuleSummaryAttributes, id: String, links: Datadog.MetricFilteringRuleLinks, type: Datadog.MetricAgentFilteringRuleSummary.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.links = links
            self.type = type
        }
    }
}

extension Datadog.MetricAgentFilteringRuleSummary.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MetricAgentFilteringRuleSummary {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metricAgentFilteringRules = "metric_agent_filtering_rules"
    }
}
