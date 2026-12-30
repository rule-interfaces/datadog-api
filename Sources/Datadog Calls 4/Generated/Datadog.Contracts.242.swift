public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_14
public import Datadog_Types_19

extension Datadog.Path.V2.SecurityMonitoring.Rule.Hygiene {
    public struct Actions: Sendable {
        package let contract: DatadogContracts.API
        package let ruleId: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Rule.Hygiene {
    public var actions: Datadog.Path.V2.SecurityMonitoring.Rule.Hygiene.Actions { .init(contract: contract, ruleId: ruleId) }
}

extension Datadog.Path.V2.SecurityMonitoring.Rule.Hygiene.Actions {
    public func get() async throws(Datadog.Failure) -> Datadog.SecurityMonitoringRuleHygieneActionResponse {
        try await self.contract.v2.securityMonitoring.rules.hygiene.actions.get(ruleId: self.ruleId)
    }

    public func create(data: Datadog.SecurityMonitoringRuleHygieneActionRequestData) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringRuleHygieneActionResponse {
        try await self.contract.v2.securityMonitoring.rules.hygiene.actions.create(ruleId: self.ruleId, DatadogContracts2.V2.SecurityMonitoring.Rules.Hygiene.Actions.Request.Create(data: data))
    }
}
