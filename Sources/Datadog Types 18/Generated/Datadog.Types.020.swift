public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricAgentFilteringRuleResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.MetricAgentFilteringRuleEntry]
        public var links: Datadog.MetricFilteringPageLinks
        public var meta: Datadog.MetricAgentFilteringRuleMeta

        public init(data: [Datadog.MetricAgentFilteringRuleEntry], links: Datadog.MetricFilteringPageLinks, meta: Datadog.MetricAgentFilteringRuleMeta) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
