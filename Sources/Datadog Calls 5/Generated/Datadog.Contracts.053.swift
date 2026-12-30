public import Datadog_Calls_1
import Datadog_Contracts_19
public import Datadog_Types_23
public import Datadog_Types_24

extension Datadog.Path.V2.StaticAnalysis.Custom {
    public struct Ruleset: Sendable {
        package let contract: DatadogContracts.API
        package let rulesetName: String
    }
}

extension Datadog.Path.V2.StaticAnalysis.Custom {
    public func ruleset(_ rulesetName: String) -> Datadog.Path.V2.StaticAnalysis.Custom.Ruleset { .init(contract: contract, rulesetName: rulesetName) }
}

extension Datadog.Path.V2.StaticAnalysis.Custom.Ruleset {
    public func get() async throws(Datadog.Failure) -> Datadog.CustomRulesetResponse { try await self.contract.v2.staticAnalysis.custom.rulesets.get(rulesetName: self.rulesetName) }

    public func update(data: Datadog.CustomRulesetRequestData? = nil) async throws(Datadog.Failure) -> Datadog.CustomRulesetResponse {
        try await self.contract.v2.staticAnalysis.custom.rulesets.update(rulesetName: self.rulesetName, DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.staticAnalysis.custom.rulesets.delete(rulesetName: self.rulesetName) }
}
