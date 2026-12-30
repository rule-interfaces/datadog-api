public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsSchemaCategoryMapperCategory: Hashable, Sendable, JSON.Coded {
        public var filter: Datadog.LogsFilter
        public var id: Int64
        public var name: String

        public init(filter: Datadog.LogsFilter, id: Int64, name: String) {
            self.filter = filter
            self.id = id
            self.name = name
        }
    }
}
