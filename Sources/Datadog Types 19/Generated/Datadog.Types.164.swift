public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpansAggregateRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var compute: [Datadog.SpansCompute]?
        public var filter: Datadog.SpansQueryFilter?
        public var groupBy: [Datadog.SpansGroupBy]?
        public var options: Datadog.SpansQueryOptions?

        public init(compute: [Datadog.SpansCompute]? = nil, filter: Datadog.SpansQueryFilter? = nil, groupBy: [Datadog.SpansGroupBy]? = nil, options: Datadog.SpansQueryOptions? = nil) {
            self.compute = compute
            self.filter = filter
            self.groupBy = groupBy
            self.options = options
        }
    }
}
