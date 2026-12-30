public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpansMetricUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var compute: Datadog.SpansMetricUpdateCompute?
        public var filter: Datadog.SpansMetricFilter?
        public var groupBy: [Datadog.SpansMetricGroupBy]?

        public init(compute: Datadog.SpansMetricUpdateCompute? = nil, filter: Datadog.SpansMetricFilter? = nil, groupBy: [Datadog.SpansMetricGroupBy]? = nil) {
            self.compute = compute
            self.filter = filter
            self.groupBy = groupBy
        }
    }
}
