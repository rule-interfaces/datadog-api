public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleCreateResponseData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.RoleCreateResponseData.TypeValue
        public var attributes: Datadog.RoleCreateAttributes?
        public var id: String?
        public var relationships: Datadog.RoleResponseRelationships?

        public init(attributes: Datadog.RoleCreateAttributes? = nil, id: String? = nil, relationships: Datadog.RoleResponseRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .roles
        }

        private init(type: Datadog.RoleCreateResponseData.TypeValue, attributes: Datadog.RoleCreateAttributes?, id: String?, relationships: Datadog.RoleResponseRelationships?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.RoleCreateResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RoleCreateResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case roles
    }
}
