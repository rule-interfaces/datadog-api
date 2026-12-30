public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricServerFilteringRuleListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.MetricServerFilteringRuleSummary]
        public var links: Datadog.MetricFilteringPageLinks
        public var meta: Datadog.MetricFilteringPageMeta

        public init(data: [Datadog.MetricServerFilteringRuleSummary], links: Datadog.MetricFilteringPageLinks, meta: Datadog.MetricFilteringPageMeta) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
