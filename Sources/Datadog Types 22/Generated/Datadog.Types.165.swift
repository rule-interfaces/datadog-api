public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleTemplateData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.RoleTemplateData.TypeValue
        public var attributes: Datadog.RoleTemplateDataAttributes?
        public var id: String?
        public var relationships: Datadog.RoleResponseRelationships?

        public init(attributes: Datadog.RoleTemplateDataAttributes? = nil, id: String? = nil, relationships: Datadog.RoleResponseRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .roles
        }

        private init(type: Datadog.RoleTemplateData.TypeValue, attributes: Datadog.RoleTemplateDataAttributes?, id: String?, relationships: Datadog.RoleResponseRelationships?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.RoleTemplateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RoleTemplateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case roles
    }
}
