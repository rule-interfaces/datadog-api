public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricFilteringRuleSummary: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MetricFilteringRuleSummaryAttributes
        public var id: String
        public var links: Datadog.MetricFilteringRuleLinks
        public var type: Datadog.MetricFilteringRuleSummary.TypeValue

        public init(attributes: Datadog.MetricFilteringRuleSummaryAttributes, id: String, links: Datadog.MetricFilteringRuleLinks, type: Datadog.MetricFilteringRuleSummary.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.links = links
            self.type = type
        }
    }
}

extension Datadog.MetricFilteringRuleSummary.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "metric_agent_filtering_rules": .metricAgentFilteringRules
            case "metric_server_filtering_rules": .metricServerFilteringRules
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .metricAgentFilteringRules: "metric_agent_filtering_rules"
        case .metricServerFilteringRules: "metric_server_filtering_rules"
        case .other(let value): value
        }
    }
}

extension Datadog.MetricFilteringRuleSummary {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metricAgentFilteringRules
        case metricServerFilteringRules
        case other(String)
    }
}
