public import Datadog_Contracts_2
public import Datadog_Types_22

extension Datadog.Path.V2.Cost.Commitments.Coverage {
    public struct Timeseries: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost.Commitments.Coverage {
    public var timeseries: Datadog.Path.V2.Cost.Commitments.Coverage.Timeseries { .init(contract: contract) }
}

extension Datadog.Path.V2.Cost.Commitments.Coverage.Timeseries {
    public func get(
        provider: DatadogContracts2.V2.Cost.Commitments.Coverage.Timeseries.Request.GetQuery.Provider,
        start: Int64,
        end: Int64,
        product: String? = nil,
        productScope: DatadogContracts2.V2.Cost.Commitments.Coverage.Timeseries.Request.GetQuery.ProductScope? = nil,
        filterBy: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.CommitmentsCoverageTimeseriesResponse {
        try await self.contract.v2.cost.commitments.coverage.timeseries.get(
            DatadogContracts2.V2.Cost.Commitments.Coverage.Timeseries.Request.GetQuery(provider: provider, start: start, end: end, product: product, productScope: productScope, filterBy: filterBy)
        )
    }
}
