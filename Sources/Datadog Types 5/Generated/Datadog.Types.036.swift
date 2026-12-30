public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorOptionsAggregation: Hashable, Sendable, JSON.Coded {
        public var groupBy: String?
        public var metric: String?
        public var type: String?

        public init(groupBy: String? = nil, metric: String? = nil, type: String? = nil) {
            self.groupBy = groupBy
            self.metric = metric
            self.type = type
        }
    }
}
