public import Datadog_Calls_1
import Datadog_Contracts_18
public import Datadog_Types_15
public import Datadog_Types_24

extension Datadog.Path.V2.Scorecard {
    public struct Rule: Sendable {
        package let contract: DatadogContracts.API
        package let ruleId: String
    }
}

extension Datadog.Path.V2.Scorecard {
    public func rule(_ ruleId: String) -> Datadog.Path.V2.Scorecard.Rule { .init(contract: contract, ruleId: ruleId) }
}

extension Datadog.Path.V2.Scorecard.Rule {
    public func update(data: Datadog.UpdateRuleRequestData? = nil) async throws(Datadog.Failure) -> Datadog.UpdateRuleResponse {
        try await self.contract.v2.scorecard.rules.update(ruleId: self.ruleId, DatadogContracts18.V2.Scorecard.Rules.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.scorecard.rules.delete(ruleId: self.ruleId) }
}
