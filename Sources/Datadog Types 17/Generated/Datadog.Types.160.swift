public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMappingResponseData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.GetMappingResponseData.TypeValue
        public var attributes: Datadog.GetMappingResponseDataAttributes?
        public var id: String?

        public init(attributes: Datadog.GetMappingResponseDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .getMappingsResponse
        }

        private init(type: Datadog.GetMappingResponseData.TypeValue, attributes: Datadog.GetMappingResponseDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.GetMappingResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GetMappingResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case getMappingsResponse = "get_mappings_response"
    }
}
