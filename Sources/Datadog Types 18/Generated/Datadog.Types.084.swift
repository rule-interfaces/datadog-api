public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsIndex: Hashable, Sendable, JSON.Coded {
        public var filter: Datadog.LogsFilter
        public var name: String
        public var dailyLimit: Int64?
        public var dailyLimitReset: Datadog.LogsDailyLimitReset?
        public var dailyLimitWarningThresholdPercentage: Double?
        public var exclusionFilters: [Datadog.LogsExclusion]?
        public var isRateLimited: Bool?
        public var numFlexLogsRetentionDays: Int64?
        public var numRetentionDays: Int64?
        public var tags: [String]?

        public init(
            filter: Datadog.LogsFilter,
            name: String,
            dailyLimit: Int64? = nil,
            dailyLimitReset: Datadog.LogsDailyLimitReset? = nil,
            dailyLimitWarningThresholdPercentage: Double? = nil,
            exclusionFilters: [Datadog.LogsExclusion]? = nil,
            isRateLimited: Bool? = nil,
            numFlexLogsRetentionDays: Int64? = nil,
            numRetentionDays: Int64? = nil,
            tags: [String]? = nil
        ) {
            self.filter = filter
            self.name = name
            self.dailyLimit = dailyLimit
            self.dailyLimitReset = dailyLimitReset
            self.dailyLimitWarningThresholdPercentage = dailyLimitWarningThresholdPercentage
            self.exclusionFilters = exclusionFilters
            self.isRateLimited = isRateLimited
            self.numFlexLogsRetentionDays = numFlexLogsRetentionDays
            self.numRetentionDays = numRetentionDays
            self.tags = tags
        }
    }
}
