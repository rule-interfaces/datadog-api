public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricServerFilteringRuleResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.MetricServerFilteringRuleEntry]
        public var links: Datadog.MetricFilteringPageLinks
        public var meta: Datadog.MetricServerFilteringRuleMeta

        public init(data: [Datadog.MetricServerFilteringRuleEntry], links: Datadog.MetricFilteringPageLinks, meta: Datadog.MetricServerFilteringRuleMeta) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
