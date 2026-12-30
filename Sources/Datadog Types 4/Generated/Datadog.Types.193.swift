public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsRetentionAggSumUsage: Hashable, Sendable, JSON.Coded {
        public var logsIndexedLogsUsageAggSum: Int64?
        public var logsLiveIndexedLogsUsageAggSum: Int64?
        public var logsRehydratedIndexedLogsUsageAggSum: Int64?
        public var retention: String?

        public init(logsIndexedLogsUsageAggSum: Int64? = nil, logsLiveIndexedLogsUsageAggSum: Int64? = nil, logsRehydratedIndexedLogsUsageAggSum: Int64? = nil, retention: String? = nil) {
            self.logsIndexedLogsUsageAggSum = logsIndexedLogsUsageAggSum
            self.logsLiveIndexedLogsUsageAggSum = logsLiveIndexedLogsUsageAggSum
            self.logsRehydratedIndexedLogsUsageAggSum = logsRehydratedIndexedLogsUsageAggSum
            self.retention = retention
        }
    }
}
