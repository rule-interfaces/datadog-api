public import Datadog_Calls_1
public import Datadog_Contracts_14
public import Datadog_Types_18

extension Datadog.Path.V2.Metrics {
    public struct ServerFilteringEntries: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Metrics {
    public var serverFilteringEntries: Datadog.Path.V2.Metrics.ServerFilteringEntries { .init(contract: contract) }
}

extension Datadog.Path.V2.Metrics.ServerFilteringEntries {
    public func list(
        pageOffset: Int64? = nil,
        pageLimit: Int64? = nil,
        filterSearch: String? = nil,
        filterType: DatadogContracts14.V2.Metrics.ServerFilteringEntries.Request.ListQuery.FilterType? = nil,
        sort: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.MetricServerFilteringEntryListResponse {
        try await self.contract.v2.metrics.serverFilteringEntries.list(
            DatadogContracts14.V2.Metrics.ServerFilteringEntries.Request.ListQuery(pageOffset: pageOffset, pageLimit: pageLimit, filterSearch: filterSearch, filterType: filterType, sort: sort)
        )
    }
}
