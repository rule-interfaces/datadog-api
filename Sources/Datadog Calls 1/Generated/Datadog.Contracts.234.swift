import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_21

extension Datadog.Path.V2.Dashboards {
    public struct Usage: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Dashboards {
    public var usage: Datadog.Path.V2.Dashboards.Usage { .init(contract: contract) }
}

extension Datadog.Path.V2.Dashboards.Usage {
    public func list(
        pageLimit: Int64? = nil,
        pageOffset: Int64? = nil,
        filterEditedBefore: String? = nil,
        filterViewedBefore: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.ListDashboardsUsageResponse {
        try await self.contract.v2.dashboards.usage.list(
            DatadogContracts2.V2.Dashboards.Usage.Request.ListQuery(pageLimit: pageLimit, pageOffset: pageOffset, filterEditedBefore: filterEditedBefore, filterViewedBefore: filterViewedBefore)
        )
    }
}
