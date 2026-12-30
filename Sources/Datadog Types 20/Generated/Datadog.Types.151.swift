public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CIAppTestsAggregationBucketsResponse: Hashable, Sendable, JSON.Coded {
        public var buckets: [Datadog.CIAppTestsBucketResponse]?

        public init(buckets: [Datadog.CIAppTestsBucketResponse]? = nil) {
            self.buckets = buckets
        }
    }
}
