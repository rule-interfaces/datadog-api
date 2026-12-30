public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsAggregateBucket: Hashable, Sendable, JSON.Coded {
        public var by: [String: JSON]?
        public var computes: [String: Datadog.LogsAggregateBucketValue]?

        public init(by: [String: JSON]? = nil, computes: [String: Datadog.LogsAggregateBucketValue]? = nil) {
            self.by = by
            self.computes = computes
        }
    }
}
