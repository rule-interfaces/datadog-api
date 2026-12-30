public import Datadog_Types_1
public import Datadog_Types_5
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagIndexingRulesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.TagIndexingRuleData]?
        public var links: Datadog.MetricsListResponseLinks?
        public var meta: Datadog.TagIndexingRulesResponseMeta?

        public init(data: [Datadog.TagIndexingRuleData]? = nil, links: Datadog.MetricsListResponseLinks? = nil, meta: Datadog.TagIndexingRulesResponseMeta? = nil) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
