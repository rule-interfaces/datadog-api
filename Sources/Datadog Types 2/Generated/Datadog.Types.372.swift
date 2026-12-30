public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataProjectionQuery: Hashable, Sendable, JSON.Coded {
        public var dataSource: String
        public var queryString: String
        public var indexes: [String]?
        public var storage: String?

        public init(dataSource: String, queryString: String, indexes: [String]? = nil, storage: String? = nil) {
            self.dataSource = dataSource
            self.queryString = queryString
            self.indexes = indexes
            self.storage = storage
        }
    }
}
