public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetScheduleRecurrenceRule: Hashable, Sendable, JSON.Coded {
        public var daysOfWeek: [String]
        public var maintenanceWindowDuration: Int64
        public var startMaintenanceWindow: String
        public var timezone: String

        public init(daysOfWeek: [String], maintenanceWindowDuration: Int64, startMaintenanceWindow: String, timezone: String) {
            self.daysOfWeek = daysOfWeek
            self.maintenanceWindowDuration = maintenanceWindowDuration
            self.startMaintenanceWindow = startMaintenanceWindow
            self.timezone = timezone
        }
    }
}
