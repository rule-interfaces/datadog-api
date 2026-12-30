public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryUsersRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var limit: Int64?
        public var query: String?
        public var selectColumns: [String]?
        public var sort: Datadog.QueryUsersRequestDataAttributesSort?
        public var wildcardSearchTerm: String?

        public init(limit: Int64? = nil, query: String? = nil, selectColumns: [String]? = nil, sort: Datadog.QueryUsersRequestDataAttributesSort? = nil, wildcardSearchTerm: String? = nil) {
            self.limit = limit
            self.query = query
            self.selectColumns = selectColumns
            self.sort = sort
            self.wildcardSearchTerm = wildcardSearchTerm
        }
    }
}
