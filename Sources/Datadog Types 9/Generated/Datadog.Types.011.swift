public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct APIKeyCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.APIKeyCreateAttributes
        public let type: Datadog.APIKeyCreateData.TypeValue

        public init(attributes: Datadog.APIKeyCreateAttributes) {
            self.attributes = attributes
            self.type = .apiKeys
        }

        private init(attributes: Datadog.APIKeyCreateAttributes, type: Datadog.APIKeyCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.APIKeyCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.APIKeyCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiKeys = "api_keys"
    }
}
