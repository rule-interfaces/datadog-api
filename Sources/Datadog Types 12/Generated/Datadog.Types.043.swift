public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceWindowUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.MaintenanceWindowUpdate.TypeValue
        public var attributes: Datadog.MaintenanceWindowUpdateAttributes?

        public init(attributes: Datadog.MaintenanceWindowUpdateAttributes? = nil) {
            self.attributes = attributes
            self.type = .maintenanceWindow
        }

        private init(type: Datadog.MaintenanceWindowUpdate.TypeValue, attributes: Datadog.MaintenanceWindowUpdateAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.MaintenanceWindowUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MaintenanceWindowUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case maintenanceWindow = "maintenance_window"
    }
}
