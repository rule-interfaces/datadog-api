public import Datadog_Contracts_6
public import Datadog_Types_24

extension Datadog.Path.V2.Cost.Commitments.Savings {
    public struct Scalar: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost.Commitments.Savings {
    public var scalar: Datadog.Path.V2.Cost.Commitments.Savings.Scalar { .init(contract: contract) }
}

extension Datadog.Path.V2.Cost.Commitments.Savings.Scalar {
    public func get(
        provider: DatadogContracts6.V2.Cost.Commitments.Savings.Scalar.Request.GetQuery.Provider,
        start: Int64,
        end: Int64,
        product: String? = nil,
        productScope: DatadogContracts6.V2.Cost.Commitments.Savings.Scalar.Request.GetQuery.ProductScope? = nil,
        filterBy: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.CommitmentsSavingsScalarResponse {
        try await self.contract.v2.cost.commitments.savings.scalar.get(
            DatadogContracts6.V2.Cost.Commitments.Savings.Scalar.Request.GetQuery(provider: provider, start: start, end: end, product: product, productScope: productScope, filterBy: filterBy)
        )
    }
}
