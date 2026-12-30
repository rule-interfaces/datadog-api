public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpansMetricResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var compute: Datadog.SpansMetricResponseCompute?
        public var filter: Datadog.SpansMetricResponseFilter?
        public var groupBy: [Datadog.SpansMetricResponseGroupBy]?

        public init(compute: Datadog.SpansMetricResponseCompute? = nil, filter: Datadog.SpansMetricResponseFilter? = nil, groupBy: [Datadog.SpansMetricResponseGroupBy]? = nil) {
            self.compute = compute
            self.filter = filter
            self.groupBy = groupBy
        }
    }
}
