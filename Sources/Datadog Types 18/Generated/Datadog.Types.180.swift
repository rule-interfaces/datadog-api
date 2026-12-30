public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMBucketResponse: Hashable, Sendable, JSON.Coded {
        public var by: [String: Datadog.RUMBucketGroupByValue]?
        public var computes: [String: Datadog.RUMAggregateBucketValue]?

        public init(by: [String: Datadog.RUMBucketGroupByValue]? = nil, computes: [String: Datadog.RUMAggregateBucketValue]? = nil) {
            self.by = by
            self.computes = computes
        }
    }
}
