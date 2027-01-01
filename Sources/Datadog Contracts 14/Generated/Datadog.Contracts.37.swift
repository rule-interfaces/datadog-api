public import Datadog_Types
public import Datadog_Types_12
public import Datadog_Types_18
public import Datadog_Types_21
public import Datadog_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts14.V1.Logs.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Indexes: Indexes.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.LogsIndexListResponse
            func create(_ request: DatadogContracts14.V1.Logs.Config.Indexes.Request.Create) async throws(Datadog.Failure) -> Datadog.LogsIndex
            func get(name: String) async throws(Datadog.Failure) -> Datadog.LogsIndex
            func replace(name: String, _ request: DatadogContracts14.V1.Logs.Config.Indexes.Request.Replace) async throws(Datadog.Failure) -> Datadog.LogsIndex
            func delete(name: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts14.V1.Logs.Config.Indexes: HTTP.Interface {}

extension DatadogContracts14.V1.Logs.Config.Indexes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/logs/config/indexes"
    }
}

extension DatadogContracts14.V1.Logs.Config.Indexes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/logs/config/indexes"
        HTTP.Body.json(DatadogContracts14.V1.Logs.Config.Indexes.Request.Create.self)
    }
}

extension DatadogContracts14.V1.Logs.Config.Indexes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/logs/config/indexes"
        \.name
    }
}

extension DatadogContracts14.V1.Logs.Config.Indexes.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/logs/config/indexes"
        \.name
        HTTP.Body.json(DatadogContracts14.V1.Logs.Config.Indexes.Request.Replace.self)
    }
}

extension DatadogContracts14.V1.Logs.Config.Indexes.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/logs/config/indexes"
        \.name
    }
}

extension DatadogContracts14.V1.Logs.Config.Indexes {
    public enum Request {}
}

extension DatadogContracts14.V1.Logs.Config.Indexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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

extension DatadogContracts14.V1.Logs.Config.Indexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var filter: Datadog.LogsFilter
        public var dailyLimit: Int64?
        public var dailyLimitReset: Datadog.LogsDailyLimitReset?
        public var dailyLimitWarningThresholdPercentage: Double?
        public var disableDailyLimit: Bool?
        public var exclusionFilters: [Datadog.LogsExclusion]?
        public var numFlexLogsRetentionDays: Int64?
        public var numRetentionDays: Int64?
        public var tags: [String]?

        public init(
            filter: Datadog.LogsFilter,
            dailyLimit: Int64? = nil,
            dailyLimitReset: Datadog.LogsDailyLimitReset? = nil,
            dailyLimitWarningThresholdPercentage: Double? = nil,
            disableDailyLimit: Bool? = nil,
            exclusionFilters: [Datadog.LogsExclusion]? = nil,
            numFlexLogsRetentionDays: Int64? = nil,
            numRetentionDays: Int64? = nil,
            tags: [String]? = nil
        ) {
            self.filter = filter
            self.dailyLimit = dailyLimit
            self.dailyLimitReset = dailyLimitReset
            self.dailyLimitWarningThresholdPercentage = dailyLimitWarningThresholdPercentage
            self.disableDailyLimit = disableDailyLimit
            self.exclusionFilters = exclusionFilters
            self.numFlexLogsRetentionDays = numFlexLogsRetentionDays
            self.numRetentionDays = numRetentionDays
            self.tags = tags
        }
    }
}
