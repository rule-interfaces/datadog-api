public import Datadog_Contracts_6
public import Datadog_Types_22

extension Datadog.Path.V2.Cost.Commitments.Utilization {
    public struct Timeseries: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost.Commitments.Utilization {
    public var timeseries: Datadog.Path.V2.Cost.Commitments.Utilization.Timeseries { .init(contract: contract) }
}

extension Datadog.Path.V2.Cost.Commitments.Utilization.Timeseries {
    public func get(
        provider: DatadogContracts6.V2.Cost.Commitments.Utilization.Timeseries.Request.GetQuery.Provider,
        start: Int64,
        end: Int64,
        product: String? = nil,
        productScope: DatadogContracts6.V2.Cost.Commitments.Utilization.Timeseries.Request.GetQuery.ProductScope? = nil,
        filterBy: String? = nil,
        commitmentType: DatadogContracts6.V2.Cost.Commitments.Utilization.Timeseries.Request.GetQuery.CommitmentType? = nil
    ) async throws(Datadog.Failure) -> Datadog.CommitmentsUtilizationTimeseriesResponse {
        try await self.contract.v2.cost.commitments.utilization.timeseries.get(
            DatadogContracts6.V2.Cost.Commitments.Utilization.Timeseries.Request.GetQuery(
                provider: provider,
                start: start,
                end: end,
                product: product,
                productScope: productScope,
                filterBy: filterBy,
                commitmentType: commitmentType
            )
        )
    }
}
