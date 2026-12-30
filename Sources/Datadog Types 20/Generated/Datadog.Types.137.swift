import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FullAPIKey: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.FullAPIKey.TypeValue.apiKeys)
        public let type: Datadog.FullAPIKey.TypeValue
        public var attributes: Datadog.FullAPIKeyAttributes?
        public var id: String?
        public var relationships: Datadog.APIKeyRelationships?

        public init(attributes: Datadog.FullAPIKeyAttributes? = nil, id: String? = nil, relationships: Datadog.APIKeyRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .apiKeys
        }

        private init(type: Datadog.FullAPIKey.TypeValue, attributes: Datadog.FullAPIKeyAttributes?, id: String?, relationships: Datadog.APIKeyRelationships?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.FullAPIKey.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FullAPIKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiKeys = "api_keys"
    }
}
