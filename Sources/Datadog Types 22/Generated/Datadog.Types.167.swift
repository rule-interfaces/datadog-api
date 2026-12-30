public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleUpdateResponseData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.RoleUpdateResponseData.TypeValue
        public var attributes: Datadog.RoleUpdateAttributes?
        public var id: String?
        public var relationships: Datadog.RoleResponseRelationships?

        public init(attributes: Datadog.RoleUpdateAttributes? = nil, id: String? = nil, relationships: Datadog.RoleResponseRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .roles
        }

        private init(type: Datadog.RoleUpdateResponseData.TypeValue, attributes: Datadog.RoleUpdateAttributes?, id: String?, relationships: Datadog.RoleResponseRelationships?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.RoleUpdateResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RoleUpdateResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case roles
    }
}
