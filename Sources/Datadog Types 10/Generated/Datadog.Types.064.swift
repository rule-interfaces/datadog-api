public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMaintenanceTemplateRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CreateMaintenanceTemplateRequestData.TypeValue
        public var attributes: Datadog.CreateMaintenanceTemplateRequestDataAttributes?

        public init(attributes: Datadog.CreateMaintenanceTemplateRequestDataAttributes? = nil) {
            self.attributes = attributes
            self.type = .maintenanceTemplates
        }

        private init(type: Datadog.CreateMaintenanceTemplateRequestData.TypeValue, attributes: Datadog.CreateMaintenanceTemplateRequestDataAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.CreateMaintenanceTemplateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateMaintenanceTemplateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case maintenanceTemplates = "maintenance_templates"
    }
}
