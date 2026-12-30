public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_23

extension Datadog.Path.V2.SecurityMonitoring.Rule {
    public struct Health: Sendable {
        package let contract: DatadogContracts.API
        package let ruleId: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Rule {
    public var health: Datadog.Path.V2.SecurityMonitoring.Rule.Health { .init(contract: contract, ruleId: ruleId) }
}

extension Datadog.Path.V2.SecurityMonitoring.Rule.Health {
    public func get(includeLogCounts: Bool? = nil, includeFieldGates: Bool? = nil) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringRuleHealthResponse {
        try await self.contract.v2.securityMonitoring.rules.health.get(
            ruleId: self.ruleId,
            DatadogContracts2.V2.SecurityMonitoring.Rules.Health.Request.GetQuery(includeLogCounts: includeLogCounts, includeFieldGates: includeFieldGates)
        )
    }
}
