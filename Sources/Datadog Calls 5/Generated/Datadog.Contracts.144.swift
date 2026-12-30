public import Datadog_Calls_1
public import Datadog_Contracts_21
public import Datadog_Types_18

extension Datadog.Path.V2.Usage {
    public struct MonthlyResources: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Usage {
    public var monthlyResources: Datadog.Path.V2.Usage.MonthlyResources { .init(contract: contract) }
}

extension Datadog.Path.V2.Usage.MonthlyResources {
    public func list(
        filterBillingDimension: String,
        filterMonth: String,
        filterView: DatadogContracts21.V2.Usage.MonthlyResources.Request.ListQuery.FilterView,
        filterIncludeDescendants: Bool? = nil,
        pageLimit: Int64? = nil,
        pageNextRecordId: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.MonthlyResourcesResponse {
        try await self.contract.v2.usage.monthlyResources.list(
            DatadogContracts21.V2.Usage.MonthlyResources.Request.ListQuery(
                filterBillingDimension: filterBillingDimension,
                filterMonth: filterMonth,
                filterView: filterView,
                filterIncludeDescendants: filterIncludeDescendants,
                pageLimit: pageLimit,
                pageNextRecordId: pageNextRecordId
            )
        )
    }
}
