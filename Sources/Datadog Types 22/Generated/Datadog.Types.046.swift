import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RoleCreateAttributes
        @Absent(Datadog.RoleCreateData.TypeValue.roles)
        public let type: Datadog.RoleCreateData.TypeValue
        public var relationships: Datadog.RoleRelationships?

        public init(attributes: Datadog.RoleCreateAttributes, relationships: Datadog.RoleRelationships? = nil) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .roles
        }

        private init(attributes: Datadog.RoleCreateAttributes, type: Datadog.RoleCreateData.TypeValue, relationships: Datadog.RoleRelationships?) {
            self.attributes = attributes
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.RoleCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RoleCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case roles
    }
}
