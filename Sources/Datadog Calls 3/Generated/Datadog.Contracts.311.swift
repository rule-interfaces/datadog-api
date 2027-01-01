public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_16
public import Datadog_Types_20

extension Datadog.Path.V2.StaticAnalysis.Custom.Ruleset.Rule {
    public struct Revisions: Sendable {
        package let contract: DatadogContracts.API
        package let rulesetName: String
        package let ruleName: String
    }
}

extension Datadog.Path.V2.StaticAnalysis.Custom.Ruleset.Rule {
    public var revisions: Datadog.Path.V2.StaticAnalysis.Custom.Ruleset.Rule.Revisions { .init(contract: contract, rulesetName: rulesetName, ruleName: ruleName) }
}

extension Datadog.Path.V2.StaticAnalysis.Custom.Ruleset.Rule.Revisions {
    public func list(pageOffset: Int64? = nil, pageLimit: Int64? = nil) async throws(Datadog.Failure) -> Datadog.CustomRuleRevisionsResponse {
        try await self.contract.v2.staticAnalysis.custom.rulesets.rules.revisions.list(
            rulesetName: self.rulesetName,
            ruleName: self.ruleName,
            DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.Request.ListQuery(pageOffset: pageOffset, pageLimit: pageLimit)
        )
    }

    public func replace(authenticationToken: String? = nil, data: Datadog.CustomRuleRevisionRequestData? = nil) async throws(Datadog.Failure) {
        try await self.contract.v2.staticAnalysis.custom.rulesets.rules.revisions.replace(
            rulesetName: self.rulesetName,
            ruleName: self.ruleName,
            DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.Request.Replace(authenticationToken: authenticationToken, data: data)
        )
    }
}
