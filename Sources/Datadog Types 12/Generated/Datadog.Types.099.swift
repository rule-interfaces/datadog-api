public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsMetricUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var compute: Datadog.LogsMetricUpdateCompute?
        public var filter: Datadog.LogsMetricFilter?
        public var groupBy: [Datadog.LogsMetricGroupBy]?

        public init(compute: Datadog.LogsMetricUpdateCompute? = nil, filter: Datadog.LogsMetricFilter? = nil, groupBy: [Datadog.LogsMetricGroupBy]? = nil) {
            self.compute = compute
            self.filter = filter
            self.groupBy = groupBy
        }
    }
}
