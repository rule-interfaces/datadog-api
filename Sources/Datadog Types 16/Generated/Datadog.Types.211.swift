public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CIAppPipelinesBucketResponse: Hashable, Sendable, JSON.Coded {
        public var by: [String: JSON]?
        public var computes: [String: Datadog.CIAppAggregateBucketValue]?

        public init(by: [String: JSON]? = nil, computes: [String: Datadog.CIAppAggregateBucketValue]? = nil) {
            self.by = by
            self.computes = computes
        }
    }
}
