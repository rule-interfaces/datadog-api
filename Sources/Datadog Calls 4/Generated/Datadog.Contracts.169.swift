public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_22

extension Datadog.Path.V2.SecurityMonitoring.Configuration.Suppressions {
    public struct Rule: Sendable {
        package let contract: DatadogContracts.API
        package let ruleId: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration.Suppressions {
    public func rule(_ ruleId: String) -> Datadog.Path.V2.SecurityMonitoring.Configuration.Suppressions.Rule { .init(contract: contract, ruleId: ruleId) }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration.Suppressions.Rule {
    public func get() async throws(Datadog.Failure) -> Datadog.SecurityMonitoringSuppressionsResponse {
        try await self.contract.v2.securityMonitoring.configuration.suppressions.rules.get(ruleId: self.ruleId)
    }
}
