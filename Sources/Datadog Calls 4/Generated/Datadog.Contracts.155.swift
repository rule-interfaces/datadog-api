public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_22

extension Datadog.Path.V2.SecurityMonitoring.Configuration.CriticalAssets {
    public struct Rule: Sendable {
        package let contract: DatadogContracts.API
        package let ruleId: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration.CriticalAssets {
    public func rule(_ ruleId: String) -> Datadog.Path.V2.SecurityMonitoring.Configuration.CriticalAssets.Rule { .init(contract: contract, ruleId: ruleId) }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration.CriticalAssets.Rule {
    public func get() async throws(Datadog.Failure) -> Datadog.SecurityMonitoringCriticalAssetsResponse {
        try await self.contract.v2.securityMonitoring.configuration.criticalAssets.rules.get(ruleId: self.ruleId)
    }
}
