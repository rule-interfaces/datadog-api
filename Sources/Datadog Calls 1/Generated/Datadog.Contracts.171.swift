import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_19

extension Datadog.Path.V2.Cost.Budget.Csv {
    public struct Validate: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost.Budget.Csv {
    public var validate: Datadog.Path.V2.Cost.Budget.Csv.Validate { .init(contract: contract) }
}

extension Datadog.Path.V2.Cost.Budget.Csv.Validate {
    public func callAsFunction() async throws(Datadog.Failure) -> Datadog.ValidationResponse { try await self.contract.v2.cost.budget.csv.validate() }
}
