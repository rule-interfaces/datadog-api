public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsMetricResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var compute: Datadog.LogsMetricResponseCompute?
        public var filter: Datadog.LogsMetricResponseFilter?
        public var groupBy: [Datadog.LogsMetricResponseGroupBy]?

        public init(compute: Datadog.LogsMetricResponseCompute? = nil, filter: Datadog.LogsMetricResponseFilter? = nil, groupBy: [Datadog.LogsMetricResponseGroupBy]? = nil) {
            self.compute = compute
            self.filter = filter
            self.groupBy = groupBy
        }
    }
}
