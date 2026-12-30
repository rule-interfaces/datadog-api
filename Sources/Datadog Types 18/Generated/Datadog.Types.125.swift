public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryEventFilteredUsersRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var eventQuery: Datadog.QueryEventFilteredUsersRequestDataAttributesEventQuery?
        public var includeRowCount: Bool?
        public var limit: Int64?
        public var query: String?
        public var selectColumns: [String]?

        public init(
            eventQuery: Datadog.QueryEventFilteredUsersRequestDataAttributesEventQuery? = nil,
            includeRowCount: Bool? = nil,
            limit: Int64? = nil,
            query: String? = nil,
            selectColumns: [String]? = nil
        ) {
            self.eventQuery = eventQuery
            self.includeRowCount = includeRowCount
            self.limit = limit
            self.query = query
            self.selectColumns = selectColumns
        }
    }
}
