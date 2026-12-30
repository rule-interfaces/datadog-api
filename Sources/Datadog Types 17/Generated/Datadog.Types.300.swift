public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogQueryDefinition: Hashable, Sendable, JSON.Coded {
        public var compute: Datadog.LogsQueryCompute?
        public var groupBy: [Datadog.LogQueryDefinitionGroupBy]?
        public var index: String?
        public var multiCompute: [Datadog.LogsQueryCompute]?
        public var search: Datadog.LogQueryDefinitionSearch?

        public init(
            compute: Datadog.LogsQueryCompute? = nil,
            groupBy: [Datadog.LogQueryDefinitionGroupBy]? = nil,
            index: String? = nil,
            multiCompute: [Datadog.LogsQueryCompute]? = nil,
            search: Datadog.LogQueryDefinitionSearch? = nil
        ) {
            self.compute = compute
            self.groupBy = groupBy
            self.index = index
            self.multiCompute = multiCompute
            self.search = search
        }
    }
}
