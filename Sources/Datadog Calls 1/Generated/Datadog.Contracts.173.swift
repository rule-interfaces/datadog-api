import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_20

extension Datadog.Path.V2.Cost.Budget {
    public struct Validate: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost.Budget {
    public var validate: Datadog.Path.V2.Cost.Budget.Validate { .init(contract: contract) }
}

extension Datadog.Path.V2.Cost.Budget.Validate {
    public func callAsFunction(data: Datadog.BudgetValidationRequestData? = nil) async throws(Datadog.Failure) -> Datadog.BudgetValidationResponse {
        try await self.contract.v2.cost.budget.validate(DatadogContracts6.V2.Cost.Budget.Validate.RequestValues.CallAsFunction(data: data))
    }
}
