public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernanceNotificationSettingsUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var assignmentNotificationsEnabled: Bool?

        public init(assignmentNotificationsEnabled: Bool? = nil) {
            self.assignmentNotificationsEnabled = assignmentNotificationsEnabled
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkDatasetsResponseMeta: Hashable, Sendable, JSON.Coded {
        public var count: Int64

        public init(count: Int64) {
            self.count = count
        }
    }
}
