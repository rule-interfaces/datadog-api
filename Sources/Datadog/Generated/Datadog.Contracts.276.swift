public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_12
public import Datadog_Types_18
public import Datadog_Types_4

extension Datadog.Path.V1.Logs.Config {
    public struct Index: Sendable {
        package let contract: DatadogContracts.API
        package let name: String
    }
}

extension Datadog.Path.V1.Logs.Config {
    public func index(_ name: String) -> Datadog.Path.V1.Logs.Config.Index { .init(contract: contract, name: name) }
}

extension Datadog.Path.V1.Logs.Config.Index {
    public func get() async throws(Datadog.Failure) -> Datadog.LogsIndex { try await self.contract.v1.logs.config.indexes.get(name: self.name) }

    public func replace(
        filter: Datadog.LogsFilter,
        dailyLimit: Int64? = nil,
        dailyLimitReset: Datadog.LogsDailyLimitReset? = nil,
        dailyLimitWarningThresholdPercentage: Double? = nil,
        disableDailyLimit: Bool? = nil,
        exclusionFilters: [Datadog.LogsExclusion]? = nil,
        numFlexLogsRetentionDays: Int64? = nil,
        numRetentionDays: Int64? = nil,
        tags: [String]? = nil
    ) async throws(Datadog.Failure) -> Datadog.LogsIndex {
        try await self.contract.v1.logs.config.indexes.replace(
            name: self.name,
            DatadogContracts14.V1.Logs.Config.Indexes.Request.Replace(
                filter: filter,
                dailyLimit: dailyLimit,
                dailyLimitReset: dailyLimitReset,
                dailyLimitWarningThresholdPercentage: dailyLimitWarningThresholdPercentage,
                disableDailyLimit: disableDailyLimit,
                exclusionFilters: exclusionFilters,
                numFlexLogsRetentionDays: numFlexLogsRetentionDays,
                numRetentionDays: numRetentionDays,
                tags: tags
            )
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v1.logs.config.indexes.delete(name: self.name) }
}
