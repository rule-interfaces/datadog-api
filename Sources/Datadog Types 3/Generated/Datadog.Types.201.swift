public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetScheduleV2RecurrenceRule: Hashable, Sendable, JSON.Coded {
        public var daysOfWeek: [String]?
        public var interval: Int64?
        public var maintenanceWindowDuration: Int64?
        public var startMaintenanceWindow: String?
        public var timezone: String?

        public init(daysOfWeek: [String]? = nil, interval: Int64? = nil, maintenanceWindowDuration: Int64? = nil, startMaintenanceWindow: String? = nil, timezone: String? = nil) {
            self.daysOfWeek = daysOfWeek
            self.interval = interval
            self.maintenanceWindowDuration = maintenanceWindowDuration
            self.startMaintenanceWindow = startMaintenanceWindow
            self.timezone = timezone
        }
    }
}
