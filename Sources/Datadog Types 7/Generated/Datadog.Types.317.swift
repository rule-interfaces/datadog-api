public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnowflakeQueryHistoryLogsIntegrationDataflowSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var joinQueryHistoryWithAccessHistoryEnabled: Bool?
        public var queryHistoryLogsIntervalMin: Int64?

        public init(joinQueryHistoryWithAccessHistoryEnabled: Bool? = nil, queryHistoryLogsIntervalMin: Int64? = nil) {
            self.joinQueryHistoryWithAccessHistoryEnabled = joinQueryHistoryWithAccessHistoryEnabled
            self.queryHistoryLogsIntervalMin = queryHistoryLogsIntervalMin
        }
    }
}
