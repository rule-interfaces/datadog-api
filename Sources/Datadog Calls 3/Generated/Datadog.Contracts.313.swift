public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_20

extension Datadog.Path.V2.StaticAnalysis.Custom.Ruleset.Rule {
    public struct Revision: Sendable {
        package let contract: DatadogContracts.API
        package let rulesetName: String
        package let ruleName: String
        package let id: String
    }
}

extension Datadog.Path.V2.StaticAnalysis.Custom.Ruleset.Rule {
    public func revision(_ id: String) -> Datadog.Path.V2.StaticAnalysis.Custom.Ruleset.Rule.Revision { .init(contract: contract, rulesetName: rulesetName, ruleName: ruleName, id: id) }
}

extension Datadog.Path.V2.StaticAnalysis.Custom.Ruleset.Rule.Revision {
    public func get() async throws(Datadog.Failure) -> Datadog.CustomRuleRevisionResponse {
        try await self.contract.v2.staticAnalysis.custom.rulesets.rules.revisions.get(rulesetName: self.rulesetName, ruleName: self.ruleName, id: self.id)
    }
}
