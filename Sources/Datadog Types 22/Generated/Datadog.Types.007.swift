public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthNMappingUpdateData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.AuthNMappingUpdateData.TypeValue
        public var attributes: Datadog.AuthNMappingUpdateAttributes?
        public var relationships: Datadog.AuthNMappingUpdateRelationships?

        public init(id: String, attributes: Datadog.AuthNMappingUpdateAttributes? = nil, relationships: Datadog.AuthNMappingUpdateRelationships? = nil) {
            self.id = id
            self.attributes = attributes
            self.relationships = relationships
            self.type = .authnMappings
        }

        private init(id: String, type: Datadog.AuthNMappingUpdateData.TypeValue, attributes: Datadog.AuthNMappingUpdateAttributes?, relationships: Datadog.AuthNMappingUpdateRelationships?) {
            self.id = id
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}

extension Datadog.AuthNMappingUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AuthNMappingUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authnMappings = "authn_mappings"
    }
}
