public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMMetricUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var compute: Datadog.RUMMetricUpdateCompute?
        public var filter: Datadog.RUMMetricFilter?
        public var groupBy: [Datadog.RUMMetricGroupBy]?

        public init(compute: Datadog.RUMMetricUpdateCompute? = nil, filter: Datadog.RUMMetricFilter? = nil, groupBy: [Datadog.RUMMetricGroupBy]? = nil) {
            self.compute = compute
            self.filter = filter
            self.groupBy = groupBy
        }
    }
}
