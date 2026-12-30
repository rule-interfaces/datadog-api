public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryAccountRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.QueryAccountRequestData.TypeValue
        public var attributes: Datadog.QueryAccountRequestDataAttributes?
        public var id: String?

        public init(attributes: Datadog.QueryAccountRequestDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .queryAccountRequest
        }

        private init(type: Datadog.QueryAccountRequestData.TypeValue, attributes: Datadog.QueryAccountRequestDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.QueryAccountRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.QueryAccountRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queryAccountRequest = "query_account_request"
    }
}
