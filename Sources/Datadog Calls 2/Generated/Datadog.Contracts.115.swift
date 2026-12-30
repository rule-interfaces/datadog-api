public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_17
public import Datadog_Types_21
public import IETF_RFC_9562

extension Datadog.Path.V2.Incidents.Config {
    public struct Rule: Sendable {
        package let contract: DatadogContracts.API
        package let ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Incidents.Config {
    public func rule(_ ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Incidents.Config.Rule { .init(contract: contract, ruleId: ruleId) }
}

extension Datadog.Path.V2.Incidents.Config.Rule {
    public func get() async throws(Datadog.Failure) -> Datadog.IncidentRuleResponse { try await self.contract.v2.incidents.config.rules.get(ruleId: self.ruleId) }

    public func update(data: Datadog.IncidentRulePatchDataRequest) async throws(Datadog.Failure) -> Datadog.IncidentRuleResponse {
        try await self.contract.v2.incidents.config.rules.update(ruleId: self.ruleId, DatadogContracts10.V2.Incidents.Config.Rules.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.incidents.config.rules.delete(ruleId: self.ruleId) }
}
