public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceTemplateData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.MaintenanceTemplateData.TypeValue
        public var attributes: Datadog.MaintenanceTemplateDataAttributes?
        public var id: String?
        public var relationships: Datadog.MaintenanceTemplateDataRelationships?

        public init(attributes: Datadog.MaintenanceTemplateDataAttributes? = nil, id: String? = nil, relationships: Datadog.MaintenanceTemplateDataRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .maintenanceTemplates
        }

        private init(
            type: Datadog.MaintenanceTemplateData.TypeValue,
            attributes: Datadog.MaintenanceTemplateDataAttributes?,
            id: String?,
            relationships: Datadog.MaintenanceTemplateDataRelationships?
        ) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.MaintenanceTemplateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MaintenanceTemplateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case maintenanceTemplates = "maintenance_templates"
    }
}
