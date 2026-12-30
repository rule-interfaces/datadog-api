import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_6

extension Datadog.Path.V2.Cost.ArbitraryRule {
    public struct Reorder: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost.ArbitraryRule {
    public var reorder: Datadog.Path.V2.Cost.ArbitraryRule.Reorder { .init(contract: contract) }
}

extension Datadog.Path.V2.Cost.ArbitraryRule.Reorder {
    public func callAsFunction(data: [Datadog.ReorderRuleResourceData]) async throws(Datadog.Failure) {
        try await self.contract.v2.cost.arbitraryRule.reorder(DatadogContracts6.V2.Cost.ArbitraryRule.Reorder.RequestValues.CallAsFunction(data: data))
    }
}
