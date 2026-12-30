public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpansAggregateBucketAttributes: Hashable, Sendable, JSON.Coded {
        public var by: [String: JSON]?
        public var compute: JSON?
        public var computes: [String: Datadog.SpansAggregateBucketValue]?

        public init(by: [String: JSON]? = nil, compute: JSON? = nil, computes: [String: Datadog.SpansAggregateBucketValue]? = nil) {
            self.by = by
            self.compute = compute
            self.computes = computes
        }
    }
}
