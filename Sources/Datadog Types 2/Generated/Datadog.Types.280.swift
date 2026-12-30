public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBackfilledMaintenanceRequestDataRelationshipsTemplateData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.CreateBackfilledMaintenanceRequestDataRelationshipsTemplateData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .maintenanceTemplates
        }

        private init(id: String, type: Datadog.CreateBackfilledMaintenanceRequestDataRelationshipsTemplateData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CreateBackfilledMaintenanceRequestDataRelationshipsTemplateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateBackfilledMaintenanceRequestDataRelationshipsTemplateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case maintenanceTemplates = "maintenance_templates"
    }
}
