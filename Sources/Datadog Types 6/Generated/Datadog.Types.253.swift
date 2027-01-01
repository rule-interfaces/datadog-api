public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchMaintenanceRequestDataRelationshipsTemplateData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.PatchMaintenanceRequestDataRelationshipsTemplateData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .maintenanceTemplates
        }

        private init(id: String, type: Datadog.PatchMaintenanceRequestDataRelationshipsTemplateData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.PatchMaintenanceRequestDataRelationshipsTemplateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PatchMaintenanceRequestDataRelationshipsTemplateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case maintenanceTemplates = "maintenance_templates"
    }
}
