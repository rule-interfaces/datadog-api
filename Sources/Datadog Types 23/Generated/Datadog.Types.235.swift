public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListConnectionsResponseData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ListConnectionsResponseData.TypeValue
        public var attributes: Datadog.ListConnectionsResponseDataAttributes?
        public var id: String?

        public init(attributes: Datadog.ListConnectionsResponseDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .listConnectionsResponse
        }

        private init(type: Datadog.ListConnectionsResponseData.TypeValue, attributes: Datadog.ListConnectionsResponseDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.ListConnectionsResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ListConnectionsResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case listConnectionsResponse = "list_connections_response"
    }
}
