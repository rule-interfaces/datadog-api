public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimelineCellContentLifecycle: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var value: JSON
        public var maintenanceWindowName: String?

        public init(field: String, value: JSON, maintenanceWindowName: String? = nil) {
            self.field = field
            self.value = value
            self.maintenanceWindowName = maintenanceWindowName
        }
    }
}
