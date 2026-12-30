public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_23

extension Datadog.Path.V2.SecurityMonitoring.Rule {
    public struct Version: Sendable {
        package let contract: DatadogContracts.API
        package let ruleId: String
        package let version: Int64
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Rule {
    public func version(_ version: Int64) -> Datadog.Path.V2.SecurityMonitoring.Rule.Version { .init(contract: contract, ruleId: ruleId, version: version) }
}

extension Datadog.Path.V2.SecurityMonitoring.Rule.Version {
    public func update() async throws(Datadog.Failure) -> Datadog.SecurityMonitoringRuleResponse {
        try await self.contract.v2.securityMonitoring.rules.restore.update(ruleId: self.ruleId, version: self.version)
    }
}
