import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_22
public import Datadog_Types_24

extension Datadog.Path.V2.Cost {
    public struct ArbitraryRule: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost {
    public var arbitraryRule: Datadog.Path.V2.Cost.ArbitraryRule { .init(contract: contract) }
}

extension Datadog.Path.V2.Cost.ArbitraryRule {
    public func list() async throws(Datadog.Failure) -> Datadog.ArbitraryRuleResponseArray { try await self.contract.v2.cost.arbitraryRule.list() }

    public func create(data: Datadog.ArbitraryCostUpsertRequestData? = nil) async throws(Datadog.Failure) -> Datadog.ArbitraryRuleResponse {
        try await self.contract.v2.cost.arbitraryRule.create(DatadogContracts6.V2.Cost.ArbitraryRule.Request.Create(data: data))
    }
}
