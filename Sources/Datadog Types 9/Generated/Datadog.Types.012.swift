public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct APIKeyUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.APIKeyUpdateAttributes
        public var id: String
        public let type: Datadog.APIKeyUpdateData.TypeValue

        public init(attributes: Datadog.APIKeyUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .apiKeys
        }

        private init(attributes: Datadog.APIKeyUpdateAttributes, id: String, type: Datadog.APIKeyUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.APIKeyUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.APIKeyUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiKeys = "api_keys"
    }
}
