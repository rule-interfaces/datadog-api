public import Datadog_Calls_1
import Datadog_Contracts_23
public import Datadog_Types_12
public import Datadog_Types_18
public import Datadog_Types_21
public import Datadog_Types_4

extension Datadog.Path.V1.Logs.Config {
    public struct Indexes: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Logs.Config {
    public var indexes: Datadog.Path.V1.Logs.Config.Indexes { .init(contract: contract) }
}

extension Datadog.Path.V1.Logs.Config.Indexes {
    public func list() async throws(Datadog.Failure) -> Datadog.LogsIndexListResponse { try await self.contract.v1.logs.config.indexes.list() }

    public func create(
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
    ) async throws(Datadog.Failure) -> Datadog.LogsIndex {
        try await self.contract.v1.logs.config.indexes.create(
            DatadogContracts23.V1.Logs.Config.Indexes.Request.Create(
                filter: filter,
                name: name,
                dailyLimit: dailyLimit,
                dailyLimitReset: dailyLimitReset,
                dailyLimitWarningThresholdPercentage: dailyLimitWarningThresholdPercentage,
                exclusionFilters: exclusionFilters,
                isRateLimited: isRateLimited,
                numFlexLogsRetentionDays: numFlexLogsRetentionDays,
                numRetentionDays: numRetentionDays,
                tags: tags
            )
        )
    }
}
