import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_20

extension Datadog.Path.V2.Cost {
    public struct AccountFilter: Sendable {
        package let contract: DatadogContracts.API
        package let cloudAccountId: Int64
    }
}

extension Datadog.Path.V2.Cost {
    public func accountFilter(_ cloudAccountId: Int64) -> Datadog.Path.V2.Cost.AccountFilter { .init(contract: contract, cloudAccountId: cloudAccountId) }
}

extension Datadog.Path.V2.Cost.AccountFilter {
    public func get() async throws(Datadog.Failure) -> Datadog.AccountFiltersResponse { try await self.contract.v2.cost.accountFilters.get(cloudAccountId: self.cloudAccountId) }

    public func update(data: Datadog.AccountFiltersPatchData) async throws(Datadog.Failure) -> Datadog.AccountFiltersResponse {
        try await self.contract.v2.cost.accountFilters.update(cloudAccountId: self.cloudAccountId, DatadogContracts6.V2.Cost.AccountFilters.Request.Update(data: data))
    }
}
