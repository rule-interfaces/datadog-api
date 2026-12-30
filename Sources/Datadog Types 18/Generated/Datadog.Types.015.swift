public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceWindowsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.MaintenanceWindow]

        public init(data: [Datadog.MaintenanceWindow]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceWindowResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MaintenanceWindow

        public init(data: Datadog.MaintenanceWindow) {
            self.data = data
        }
    }
}
