public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryResponseData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.QueryResponseData.TypeValue
        public var attributes: Datadog.QueryResponseDataAttributes?
        public var id: String?

        public init(attributes: Datadog.QueryResponseDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .queryResponse
        }

        private init(type: Datadog.QueryResponseData.TypeValue, attributes: Datadog.QueryResponseDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.QueryResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.QueryResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queryResponse = "query_response"
    }
}
