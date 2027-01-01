public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_15
public import Datadog_Types_9

extension Datadog.Path.V2.StaticAnalysis.Ai.Ruleset.Rule {
    public struct Revisions: Sendable {
        package let contract: DatadogContracts.API
        package let rulesetName: String
        package let ruleName: String
    }
}

extension Datadog.Path.V2.StaticAnalysis.Ai.Ruleset.Rule {
    public var revisions: Datadog.Path.V2.StaticAnalysis.Ai.Ruleset.Rule.Revisions { .init(contract: contract, rulesetName: rulesetName, ruleName: ruleName) }
}

extension Datadog.Path.V2.StaticAnalysis.Ai.Ruleset.Rule.Revisions {
    public func list(pageOffset: Int64? = nil, pageLimit: Int64? = nil) async throws(Datadog.Failure) -> Datadog.AiCustomRuleRevisionsResponse {
        try await self.contract.v2.staticAnalysis.ai.rulesets.rules.revisions.list(
            rulesetName: self.rulesetName,
            ruleName: self.ruleName,
            DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Rules.Revisions.Request.ListQuery(pageOffset: pageOffset, pageLimit: pageLimit)
        )
    }

    public func create(data: Datadog.AiCustomRuleRevisionRequestData? = nil) async throws(Datadog.Failure) {
        try await self.contract.v2.staticAnalysis.ai.rulesets.rules.revisions.create(
            rulesetName: self.rulesetName,
            ruleName: self.ruleName,
            DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Rules.Revisions.Request.Create(data: data)
        )
    }
}
