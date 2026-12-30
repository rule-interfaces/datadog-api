public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryEventFilteredUsersRequestDataAttributesEventQuery: Hashable, Sendable, JSON.Coded {
        public var query: String?
        public var timeFrame: Datadog.QueryEventFilteredUsersRequestDataAttributesEventQueryTimeFrame?

        public init(query: String? = nil, timeFrame: Datadog.QueryEventFilteredUsersRequestDataAttributesEventQueryTimeFrame? = nil) {
            self.query = query
            self.timeFrame = timeFrame
        }
    }
}
