public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryEventFilteredUsersRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.QueryEventFilteredUsersRequestData.TypeValue
        public var attributes: Datadog.QueryEventFilteredUsersRequestDataAttributes?
        public var id: String?

        public init(attributes: Datadog.QueryEventFilteredUsersRequestDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .queryEventFilteredUsersRequest
        }

        private init(type: Datadog.QueryEventFilteredUsersRequestData.TypeValue, attributes: Datadog.QueryEventFilteredUsersRequestDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.QueryEventFilteredUsersRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.QueryEventFilteredUsersRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queryEventFilteredUsersRequest = "query_event_filtered_users_request"
    }
}
