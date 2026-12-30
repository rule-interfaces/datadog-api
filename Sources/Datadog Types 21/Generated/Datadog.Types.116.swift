import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartialAPIKey: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.PartialAPIKey.TypeValue.apiKeys)
        public let type: Datadog.PartialAPIKey.TypeValue
        public var attributes: Datadog.PartialAPIKeyAttributes?
        public var id: String?
        public var relationships: Datadog.APIKeyRelationships?

        public init(attributes: Datadog.PartialAPIKeyAttributes? = nil, id: String? = nil, relationships: Datadog.APIKeyRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .apiKeys
        }

        private init(type: Datadog.PartialAPIKey.TypeValue, attributes: Datadog.PartialAPIKeyAttributes?, id: String?, relationships: Datadog.APIKeyRelationships?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.PartialAPIKey.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PartialAPIKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiKeys = "api_keys"
    }
}
