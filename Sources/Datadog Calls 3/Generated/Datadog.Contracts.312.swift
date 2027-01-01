public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_14

extension Datadog.Path.V2.StaticAnalysis.Custom.Ruleset.Rule.Revisions {
    public struct Revert: Sendable {
        package let contract: DatadogContracts.API
        package let rulesetName: String
        package let ruleName: String
    }
}

extension Datadog.Path.V2.StaticAnalysis.Custom.Ruleset.Rule.Revisions {
    public var revert: Datadog.Path.V2.StaticAnalysis.Custom.Ruleset.Rule.Revisions.Revert { .init(contract: contract, rulesetName: rulesetName, ruleName: ruleName) }
}

extension Datadog.Path.V2.StaticAnalysis.Custom.Ruleset.Rule.Revisions.Revert {
    public func callAsFunction(data: Datadog.RevertCustomRuleRevisionRequestData? = nil) async throws(Datadog.Failure) {
        try await self.contract.v2.staticAnalysis.custom.rulesets.rules.revisions.revert(
            rulesetName: self.rulesetName,
            ruleName: self.ruleName,
            DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.Revert.RequestValues.CallAsFunction(data: data)
        )
    }
}
