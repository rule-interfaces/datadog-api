import Datadog_Contracts_1
public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_20

extension Datadog.Path.V2 {
    public struct Budgets: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var budgets: Datadog.Path.V2.Budgets { .init(contract: contract) }
}

extension Datadog.Path.V2.Budgets {
    public func list() async throws(Datadog.Failure) -> Datadog.AiGatewayBudgetListResponse { try await self.contract.v2.budgets.list() }

    public func create(data: Datadog.AiGatewayBudgetCreateData) async throws(Datadog.Failure) -> Datadog.AiGatewayBudgetResponse {
        try await self.contract.v2.budgets.create(DatadogContracts1.V2.Budgets.Request.Create(data: data))
    }
}
