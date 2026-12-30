public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOTimeSliceCondition: Hashable, Sendable, JSON.Coded {
        public var comparator: String
        public var query: Datadog.SLOTimeSliceQuery
        public var threshold: Double
        public var queryIntervalSeconds: Int32?

        public init(comparator: String, query: Datadog.SLOTimeSliceQuery, threshold: Double, queryIntervalSeconds: Int32? = nil) {
            self.comparator = comparator
            self.query = query
            self.threshold = threshold
            self.queryIntervalSeconds = queryIntervalSeconds
        }
    }
}
