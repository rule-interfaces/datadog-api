public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthNMappingCreateData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.AuthNMappingCreateData.TypeValue
        public var attributes: Datadog.AuthNMappingCreateAttributes?
        public var relationships: Datadog.AuthNMappingCreateRelationships?

        public init(attributes: Datadog.AuthNMappingCreateAttributes? = nil, relationships: Datadog.AuthNMappingCreateRelationships? = nil) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .authnMappings
        }

        private init(type: Datadog.AuthNMappingCreateData.TypeValue, attributes: Datadog.AuthNMappingCreateAttributes?, relationships: Datadog.AuthNMappingCreateRelationships?) {
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}

extension Datadog.AuthNMappingCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AuthNMappingCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authnMappings = "authn_mappings"
    }
}
