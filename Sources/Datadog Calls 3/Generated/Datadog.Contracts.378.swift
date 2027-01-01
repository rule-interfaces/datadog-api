public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_24

extension Datadog.Path.V2.Tags {
    public struct Ruleset: Sendable {
        package let contract: DatadogContracts.API
        package let rulesetId: String
    }
}

extension Datadog.Path.V2.Tags {
    public func ruleset(_ rulesetId: String) -> Datadog.Path.V2.Tags.Ruleset { .init(contract: contract, rulesetId: rulesetId) }
}

extension Datadog.Path.V2.Tags.Ruleset {
    public func get() async throws(Datadog.Failure) -> Datadog.RulesetResp { try await self.contract.v2.tags.enrichment.get(rulesetId: self.rulesetId) }

    public func update(data: Datadog.UpdateRulesetRequestData? = nil) async throws(Datadog.Failure) -> Datadog.RulesetResp {
        try await self.contract.v2.tags.enrichment.update(rulesetId: self.rulesetId, DatadogContracts12.V2.Tags.Enrichment.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.tags.enrichment.delete(rulesetId: self.rulesetId) }
}
