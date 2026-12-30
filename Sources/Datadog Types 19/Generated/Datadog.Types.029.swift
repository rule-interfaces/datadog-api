public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_15
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagIndexingRuleExemptionsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.TagIndexingRuleExemptionData]?
        public var links: Datadog.MetricsListResponseLinks?
        public var meta: Datadog.MetricPaginationMeta?

        public init(data: [Datadog.TagIndexingRuleExemptionData]? = nil, links: Datadog.MetricsListResponseLinks? = nil, meta: Datadog.MetricPaginationMeta? = nil) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
