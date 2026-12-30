public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_19

extension Datadog.Path.V2.Governance.TagRule {
    public struct Score: Sendable {
        package let contract: DatadogContracts.API
        package let ruleId: String
    }
}

extension Datadog.Path.V2.Governance.TagRule {
    public var score: Datadog.Path.V2.Governance.TagRule.Score { .init(contract: contract, ruleId: ruleId) }
}

extension Datadog.Path.V2.Governance.TagRule.Score {
    public func get(tsStart: Int64? = nil, tsEnd: Int64? = nil) async throws(Datadog.Failure) -> Datadog.TagRuleScoreResponse {
        try await self.contract.v2.governance.tagRules.score.get(ruleId: self.ruleId, DatadogContracts9.V2.Governance.TagRules.Score.Request.GetQuery(tsStart: tsStart, tsEnd: tsEnd))
    }
}
