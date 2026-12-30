public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthNMapping: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.AuthNMapping.TypeValue
        public var attributes: Datadog.AuthNMappingAttributes?
        public var relationships: Datadog.AuthNMappingRelationships?

        public init(id: String, attributes: Datadog.AuthNMappingAttributes? = nil, relationships: Datadog.AuthNMappingRelationships? = nil) {
            self.id = id
            self.attributes = attributes
            self.relationships = relationships
            self.type = .authnMappings
        }

        private init(id: String, type: Datadog.AuthNMapping.TypeValue, attributes: Datadog.AuthNMappingAttributes?, relationships: Datadog.AuthNMappingRelationships?) {
            self.id = id
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}

extension Datadog.AuthNMapping.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AuthNMapping {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authnMappings = "authn_mappings"
    }
}
