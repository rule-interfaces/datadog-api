public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_23

extension Datadog.Path.V2.StaticAnalysis.Custom.Ruleset {
    public struct Rule: Sendable {
        package let contract: DatadogContracts.API
        package let rulesetName: String
        package let ruleName: String
    }
}

extension Datadog.Path.V2.StaticAnalysis.Custom.Ruleset {
    public func rule(_ ruleName: String) -> Datadog.Path.V2.StaticAnalysis.Custom.Ruleset.Rule { .init(contract: contract, rulesetName: rulesetName, ruleName: ruleName) }
}

extension Datadog.Path.V2.StaticAnalysis.Custom.Ruleset.Rule {
    public func get() async throws(Datadog.Failure) -> Datadog.CustomRuleResponse {
        try await self.contract.v2.staticAnalysis.custom.rulesets.rules.get(rulesetName: self.rulesetName, ruleName: self.ruleName)
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.staticAnalysis.custom.rulesets.rules.delete(rulesetName: self.rulesetName, ruleName: self.ruleName) }
}
