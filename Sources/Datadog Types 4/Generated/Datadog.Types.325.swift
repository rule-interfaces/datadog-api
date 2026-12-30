public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceDataRelationshipsTemplateData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.MaintenanceDataRelationshipsTemplateData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .maintenanceTemplates
        }

        private init(id: String, type: Datadog.MaintenanceDataRelationshipsTemplateData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.MaintenanceDataRelationshipsTemplateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MaintenanceDataRelationshipsTemplateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case maintenanceTemplates = "maintenance_templates"
    }
}
