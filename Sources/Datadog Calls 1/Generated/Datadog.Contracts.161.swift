import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_16

extension Datadog.Path.V2.Cost {
    public struct CloudAccounts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost {
    public var cloudAccounts: Datadog.Path.V2.Cost.CloudAccounts { .init(contract: contract) }
}

extension Datadog.Path.V2.Cost.CloudAccounts {
    public func list(filterCloud: String? = nil) async throws(Datadog.Failure) -> Datadog.CloudCostAccountsResponse {
        try await self.contract.v2.cost.cloudAccounts.list(DatadogContracts2.V2.Cost.CloudAccounts.Request.ListQuery(filterCloud: filterCloud))
    }
}
