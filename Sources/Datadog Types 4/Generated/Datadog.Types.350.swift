public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsQueryCompute: Hashable, Sendable, JSON.Coded {
        public var aggregation: String
        public var facet: String?
        public var interval: Int64?

        public init(aggregation: String, facet: String? = nil, interval: Int64? = nil) {
            self.aggregation = aggregation
            self.facet = facet
            self.interval = interval
        }
    }
}
