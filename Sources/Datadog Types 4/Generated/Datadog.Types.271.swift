public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsRetentionSumUsage: Hashable, Sendable, JSON.Coded {
        public var logsIndexedLogsUsageSum: Int64?
        public var logsLiveIndexedLogsUsageSum: Int64?
        public var logsRehydratedIndexedLogsUsageSum: Int64?
        public var retention: String?

        public init(logsIndexedLogsUsageSum: Int64? = nil, logsLiveIndexedLogsUsageSum: Int64? = nil, logsRehydratedIndexedLogsUsageSum: Int64? = nil, retention: String? = nil) {
            self.logsIndexedLogsUsageSum = logsIndexedLogsUsageSum
            self.logsLiveIndexedLogsUsageSum = logsLiveIndexedLogsUsageSum
            self.logsRehydratedIndexedLogsUsageSum = logsRehydratedIndexedLogsUsageSum
            self.retention = retention
        }
    }
}
