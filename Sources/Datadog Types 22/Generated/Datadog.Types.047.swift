public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RoleUpdateAttributes
        public var id: String
        public let type: Datadog.RoleUpdateData.TypeValue
        public var relationships: Datadog.RoleRelationships?

        public init(attributes: Datadog.RoleUpdateAttributes, id: String, relationships: Datadog.RoleRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .roles
        }

        private init(attributes: Datadog.RoleUpdateAttributes, id: String, type: Datadog.RoleUpdateData.TypeValue, relationships: Datadog.RoleRelationships?) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.RoleUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RoleUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case roles
    }
}
