public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricServerFilteringRuleSummary: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MetricServerFilteringRuleSummaryAttributes
        public var id: String
        public var links: Datadog.MetricFilteringRuleLinks
        public let type: Datadog.MetricServerFilteringRuleSummary.TypeValue

        public init(attributes: Datadog.MetricServerFilteringRuleSummaryAttributes, id: String, links: Datadog.MetricFilteringRuleLinks) {
            self.attributes = attributes
            self.id = id
            self.links = links
            self.type = .metricServerFilteringRules
        }

        private init(attributes: Datadog.MetricServerFilteringRuleSummaryAttributes, id: String, links: Datadog.MetricFilteringRuleLinks, type: Datadog.MetricServerFilteringRuleSummary.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.links = links
            self.type = type
        }
    }
}

extension Datadog.MetricServerFilteringRuleSummary.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MetricServerFilteringRuleSummary {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metricServerFilteringRules = "metric_server_filtering_rules"
    }
}
