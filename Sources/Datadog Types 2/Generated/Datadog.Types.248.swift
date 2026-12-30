public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DerivedMetricQuery: Hashable, Sendable, JSON.Coded {
        public var dataSource: String
        public var name: String
        public var query: String

        public init(dataSource: String, name: String, query: String) {
            self.dataSource = dataSource
            self.name = name
            self.query = query
        }
    }
}
