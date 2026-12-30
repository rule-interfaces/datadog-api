public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendationsAggregateBucket: Hashable, Sendable, JSON.Coded {
        public var by: [String: String]
        public var computes: [String: Datadog.RecommendationsAggregateBucketValue]
        public var currency: String?

        public init(by: [String: String], computes: [String: Datadog.RecommendationsAggregateBucketValue], currency: String? = nil) {
            self.by = by
            self.computes = computes
            self.currency = currency
        }
    }
}
