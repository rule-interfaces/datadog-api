public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_20
public import Datadog_Types_9

extension Datadog.Path.V2.StaticAnalysis.Ai.Ruleset {
    public struct Rules: Sendable {
        package let contract: DatadogContracts.API
        package let rulesetName: String
    }
}

extension Datadog.Path.V2.StaticAnalysis.Ai.Ruleset {
    public var rules: Datadog.Path.V2.StaticAnalysis.Ai.Ruleset.Rules { .init(contract: contract, rulesetName: rulesetName) }
}

extension Datadog.Path.V2.StaticAnalysis.Ai.Ruleset.Rules {
    public func create(data: Datadog.AiCustomRuleRequestData? = nil) async throws(Datadog.Failure) -> Datadog.AiCustomRuleResponse {
        try await self.contract.v2.staticAnalysis.ai.rulesets.rules.create(rulesetName: self.rulesetName, DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Rules.Request.Create(data: data))
    }
}
