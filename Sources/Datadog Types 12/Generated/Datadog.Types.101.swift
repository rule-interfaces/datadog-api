public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceWindow: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MaintenanceWindowAttributes
        public var id: String
        public let type: Datadog.MaintenanceWindow.TypeValue

        public init(attributes: Datadog.MaintenanceWindowAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .maintenanceWindow
        }

        private init(attributes: Datadog.MaintenanceWindowAttributes, id: String, type: Datadog.MaintenanceWindow.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.MaintenanceWindow.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MaintenanceWindow {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case maintenanceWindow = "maintenance_window"
    }
}
