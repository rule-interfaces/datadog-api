public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_22
public import Datadog_Types_9

extension Datadog.Path.V2.StaticAnalysis.Ai {
    public struct Ruleset: Sendable {
        package let contract: DatadogContracts.API
        package let rulesetName: String
    }
}

extension Datadog.Path.V2.StaticAnalysis.Ai {
    public func ruleset(_ rulesetName: String) -> Datadog.Path.V2.StaticAnalysis.Ai.Ruleset { .init(contract: contract, rulesetName: rulesetName) }
}

extension Datadog.Path.V2.StaticAnalysis.Ai.Ruleset {
    public func get() async throws(Datadog.Failure) -> Datadog.AiCustomRulesetResponse { try await self.contract.v2.staticAnalysis.ai.rulesets.get(rulesetName: self.rulesetName) }

    public func update(data: Datadog.AiCustomRulesetUpdateData? = nil) async throws(Datadog.Failure) {
        try await self.contract.v2.staticAnalysis.ai.rulesets.update(rulesetName: self.rulesetName, DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.staticAnalysis.ai.rulesets.delete(rulesetName: self.rulesetName) }
}
