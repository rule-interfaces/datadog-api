public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnowflakeTaskHistoryLogsIntegrationDataflowSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var taskHistoryLogsIntervalMin: Int64?

        public init(taskHistoryLogsIntervalMin: Int64? = nil) {
            self.taskHistoryLogsIntervalMin = taskHistoryLogsIntervalMin
        }
    }
}
