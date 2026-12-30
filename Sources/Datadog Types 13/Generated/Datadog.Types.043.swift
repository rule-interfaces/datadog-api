public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchMaintenanceTemplateRequestData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.PatchMaintenanceTemplateRequestData.TypeValue
        public var attributes: Datadog.PatchMaintenanceTemplateRequestDataAttributes?

        public init(id: String, attributes: Datadog.PatchMaintenanceTemplateRequestDataAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .maintenanceTemplates
        }

        private init(id: String, type: Datadog.PatchMaintenanceTemplateRequestData.TypeValue, attributes: Datadog.PatchMaintenanceTemplateRequestDataAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.PatchMaintenanceTemplateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PatchMaintenanceTemplateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case maintenanceTemplates = "maintenance_templates"
    }
}
