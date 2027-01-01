public import Datadog_Contracts_2
public import Datadog_Types_22

extension Datadog.Path.V2.Cost.Commitments {
    public struct CommitmentList: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost.Commitments {
    public var commitmentList: Datadog.Path.V2.Cost.Commitments.CommitmentList { .init(contract: contract) }
}

extension Datadog.Path.V2.Cost.Commitments.CommitmentList {
    public func get(
        provider: DatadogContracts2.V2.Cost.Commitments.CommitmentList.Request.GetQuery.Provider,
        start: Int64,
        end: Int64,
        product: String? = nil,
        productScope: DatadogContracts2.V2.Cost.Commitments.CommitmentList.Request.GetQuery.ProductScope? = nil,
        filterBy: String? = nil,
        commitmentType: DatadogContracts2.V2.Cost.Commitments.CommitmentList.Request.GetQuery.CommitmentType? = nil
    ) async throws(Datadog.Failure) -> Datadog.CommitmentsListResponse {
        try await self.contract.v2.cost.commitments.commitmentList.get(
            DatadogContracts2.V2.Cost.Commitments.CommitmentList.Request.GetQuery(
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
