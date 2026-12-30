public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_21
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMAnalyticsAggregateResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMAggregationBucketsResponse?
        public var links: Datadog.RUMResponseLinks?
        public var meta: Datadog.RUMResponseMetadata?

        public init(data: Datadog.RUMAggregationBucketsResponse? = nil, links: Datadog.RUMResponseLinks? = nil, meta: Datadog.RUMResponseMetadata? = nil) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
