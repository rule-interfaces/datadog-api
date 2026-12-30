public import Datadog_Contracts_6
public import Datadog_Types_24

extension Datadog.Path.V2.Cost.Commitments.Utilization {
    public struct Scalar: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost.Commitments.Utilization {
    public var scalar: Datadog.Path.V2.Cost.Commitments.Utilization.Scalar { .init(contract: contract) }
}

extension Datadog.Path.V2.Cost.Commitments.Utilization.Scalar {
    public func get(
        provider: DatadogContracts6.V2.Cost.Commitments.Utilization.Scalar.Request.GetQuery.Provider,
        start: Int64,
        end: Int64,
        product: String? = nil,
        productScope: DatadogContracts6.V2.Cost.Commitments.Utilization.Scalar.Request.GetQuery.ProductScope? = nil,
        filterBy: String? = nil,
        commitmentType: DatadogContracts6.V2.Cost.Commitments.Utilization.Scalar.Request.GetQuery.CommitmentType? = nil
    ) async throws(Datadog.Failure) -> Datadog.CommitmentsUtilizationScalarResponse {
        try await self.contract.v2.cost.commitments.utilization.scalar.get(
            DatadogContracts6.V2.Cost.Commitments.Utilization.Scalar.Request.GetQuery(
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
