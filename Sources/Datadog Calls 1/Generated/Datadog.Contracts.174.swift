import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_22

extension Datadog.Path.V2.Cost {
    public struct Budgets: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost {
    public var budgets: Datadog.Path.V2.Cost.Budgets { .init(contract: contract) }
}

extension Datadog.Path.V2.Cost.Budgets {
    public func list() async throws(Datadog.Failure) -> Datadog.BudgetArray { try await self.contract.v2.cost.budgets.list() }
}
