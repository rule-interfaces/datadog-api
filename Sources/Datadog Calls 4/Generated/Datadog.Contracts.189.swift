public import Datadog_Calls_1
public import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_19

extension Datadog.Path.V2.SecurityMonitoring.Rules {
    public struct Health: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Rules {
    public var health: Datadog.Path.V2.SecurityMonitoring.Rules.Health { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.Rules.Health {
    public func list(status: DatadogContracts2.V2.SecurityMonitoring.Rules.Health.Request.ListQuery.Status? = nil) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringRuleHealthListResponse {
        try await self.contract.v2.securityMonitoring.rules.health.list(DatadogContracts2.V2.SecurityMonitoring.Rules.Health.Request.ListQuery(status: status))
    }
}
