import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_22

extension Datadog.Path.V2.Cost {
    public struct BudgetStep: Sendable {
        package let contract: DatadogContracts.API
        package let budgetId: String
    }
}

extension Datadog.Path.V2.Cost {
    public func budget(_ budgetId: String) -> Datadog.Path.V2.Cost.BudgetStep { .init(contract: contract, budgetId: budgetId) }
}

extension Datadog.Path.V2.Cost.BudgetStep {
    public func get(actual: Bool? = nil, forecast: Bool? = nil, start: Int64? = nil, end: Int64? = nil) async throws(Datadog.Failure) -> Datadog.BudgetWithEntries {
        try await self.contract.v2.cost.budget.get(budgetId: self.budgetId, DatadogContracts6.V2.Cost.Budget.Request.GetQuery(actual: actual, forecast: forecast, start: start, end: end))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.cost.budget.delete(budgetId: self.budgetId) }
}
