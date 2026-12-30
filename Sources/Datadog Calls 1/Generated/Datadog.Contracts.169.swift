import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_22

extension Datadog.Path.V2.Cost {
    public struct Budget: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost {
    public var budget: Datadog.Path.V2.Cost.Budget { .init(contract: contract) }
}

extension Datadog.Path.V2.Cost.Budget {
    public func update(data: Datadog.BudgetWithEntriesData? = nil, meta: Datadog.BudgetWithEntriesMeta? = nil) async throws(Datadog.Failure) -> Datadog.BudgetWithEntries {
        try await self.contract.v2.cost.budget.update(DatadogContracts6.V2.Cost.Budget.Request.Update(data: data, meta: meta))
    }
}
