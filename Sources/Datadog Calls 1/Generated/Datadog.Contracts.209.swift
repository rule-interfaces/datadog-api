import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_23

extension Datadog.Path.V2.Cost.BudgetStep {
    public struct CustomForecast: Sendable {
        package let contract: DatadogContracts.API
        package let budgetId: String
    }
}

extension Datadog.Path.V2.Cost.BudgetStep {
    public var customForecast: Datadog.Path.V2.Cost.BudgetStep.CustomForecast { .init(contract: contract, budgetId: budgetId) }
}

extension Datadog.Path.V2.Cost.BudgetStep.CustomForecast {
    public func get() async throws(Datadog.Failure) -> Datadog.CustomForecastResponse { try await self.contract.v2.cost.budget.customForecast.get(budgetId: self.budgetId) }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.cost.budget.customForecast.delete(budgetId: self.budgetId) }
}
