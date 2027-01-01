import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_22
public import Datadog_Types_24

extension Datadog.Path.V2.Cost {
    public struct ArbitraryRuleStep: Sendable {
        package let contract: DatadogContracts.API
        package let ruleId: Int64
    }
}

extension Datadog.Path.V2.Cost {
    public func arbitraryRule(_ ruleId: Int64) -> Datadog.Path.V2.Cost.ArbitraryRuleStep { .init(contract: contract, ruleId: ruleId) }
}

extension Datadog.Path.V2.Cost.ArbitraryRuleStep {
    public func get() async throws(Datadog.Failure) -> Datadog.ArbitraryRuleResponse { try await self.contract.v2.cost.arbitraryRule.get(ruleId: self.ruleId) }

    public func update(data: Datadog.ArbitraryCostUpsertRequestData? = nil) async throws(Datadog.Failure) -> Datadog.ArbitraryRuleResponse {
        try await self.contract.v2.cost.arbitraryRule.update(ruleId: self.ruleId, DatadogContracts2.V2.Cost.ArbitraryRule.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.cost.arbitraryRule.delete(ruleId: self.ruleId) }
}
