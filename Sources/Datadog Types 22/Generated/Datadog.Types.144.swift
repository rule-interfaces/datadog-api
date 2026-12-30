public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Role: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.Role.TypeValue
        public var attributes: Datadog.RoleAttributes?
        public var id: String?
        public var relationships: Datadog.RoleResponseRelationships?

        public init(attributes: Datadog.RoleAttributes? = nil, id: String? = nil, relationships: Datadog.RoleResponseRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .roles
        }

        private init(type: Datadog.Role.TypeValue, attributes: Datadog.RoleAttributes?, id: String?, relationships: Datadog.RoleResponseRelationships?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.Role.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.Role {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case roles
    }
}
