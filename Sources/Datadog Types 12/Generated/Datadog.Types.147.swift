public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodeTypesResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.NodeTypesResponseDataAttributes
        public var id: String
        public let type: Datadog.NodeTypesResponseData.TypeValue

        public init(attributes: Datadog.NodeTypesResponseDataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .getNodeTypesResponse
        }

        private init(attributes: Datadog.NodeTypesResponseDataAttributes, id: String, type: Datadog.NodeTypesResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.NodeTypesResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.NodeTypesResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case getNodeTypesResponse = "get_node_types_response"
    }
}
