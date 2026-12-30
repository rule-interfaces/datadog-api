public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CIAppPipelinesAggregationBucketsResponse: Hashable, Sendable, JSON.Coded {
        public var buckets: [Datadog.CIAppPipelinesBucketResponse]?

        public init(buckets: [Datadog.CIAppPipelinesBucketResponse]? = nil) {
            self.buckets = buckets
        }
    }
}
