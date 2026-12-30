public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMAggregationBucketsResponse: Hashable, Sendable, JSON.Coded {
        public var buckets: [Datadog.RUMBucketResponse]?

        public init(buckets: [Datadog.RUMBucketResponse]? = nil) {
            self.buckets = buckets
        }
    }
}
