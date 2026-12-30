public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceWindowCreate: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MaintenanceWindowCreateAttributes
        public let type: Datadog.MaintenanceWindowCreate.TypeValue

        public init(attributes: Datadog.MaintenanceWindowCreateAttributes) {
            self.attributes = attributes
            self.type = .maintenanceWindow
        }

        private init(attributes: Datadog.MaintenanceWindowCreateAttributes, type: Datadog.MaintenanceWindowCreate.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.MaintenanceWindowCreate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MaintenanceWindowCreate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case maintenanceWindow = "maintenance_window"
    }
}
