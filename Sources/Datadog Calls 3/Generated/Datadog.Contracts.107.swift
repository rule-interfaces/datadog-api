public import Datadog_Calls_1
public import Datadog_Contracts_14
public import Datadog_Types_18

extension Datadog.Path.V2.Metrics {
    public struct AgentFilteringEntries: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Metrics {
    public var agentFilteringEntries: Datadog.Path.V2.Metrics.AgentFilteringEntries { .init(contract: contract) }
}

extension Datadog.Path.V2.Metrics.AgentFilteringEntries {
    public func list(
        pageOffset: Int64? = nil,
        pageLimit: Int64? = nil,
        filterSearch: String? = nil,
        filterType: DatadogContracts14.V2.Metrics.AgentFilteringEntries.Request.ListQuery.FilterType? = nil,
        sort: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.MetricAgentFilteringEntryListResponse {
        try await self.contract.v2.metrics.agentFilteringEntries.list(
            DatadogContracts14.V2.Metrics.AgentFilteringEntries.Request.ListQuery(pageOffset: pageOffset, pageLimit: pageLimit, filterSearch: filterSearch, filterType: filterType, sort: sort)
        )
    }
}
