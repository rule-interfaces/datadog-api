public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CIAppPipelinesAnalyticsAggregateResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CIAppPipelinesAggregationBucketsResponse?
        public var links: Datadog.CIAppResponseLinks?
        public var meta: Datadog.CIAppResponseMetadata?

        public init(data: Datadog.CIAppPipelinesAggregationBucketsResponse? = nil, links: Datadog.CIAppResponseLinks? = nil, meta: Datadog.CIAppResponseMetadata? = nil) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
