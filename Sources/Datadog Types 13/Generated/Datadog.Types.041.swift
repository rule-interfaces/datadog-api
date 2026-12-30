public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchMaintenanceUpdateRequestData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.PatchMaintenanceUpdateRequestData.TypeValue
        public var attributes: Datadog.PatchMaintenanceUpdateRequestDataAttributes?

        public init(id: String, attributes: Datadog.PatchMaintenanceUpdateRequestDataAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .maintenanceUpdates
        }

        private init(id: String, type: Datadog.PatchMaintenanceUpdateRequestData.TypeValue, attributes: Datadog.PatchMaintenanceUpdateRequestDataAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.PatchMaintenanceUpdateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PatchMaintenanceUpdateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case maintenanceUpdates = "maintenance_updates"
    }
}
