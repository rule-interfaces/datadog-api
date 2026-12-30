public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_22
public import Datadog_Types_23

extension Datadog.Path.V2.SecurityMonitoring.Configuration.Suppressions {
    public struct Rules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration.Suppressions {
    public var rules: Datadog.Path.V2.SecurityMonitoring.Configuration.Suppressions.Rules { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration.Suppressions.Rules {
    public func create(_ request: Datadog.SecurityMonitoringRuleCreatePayload) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringSuppressionsResponse {
        try await self.contract.v2.securityMonitoring.configuration.suppressions.rules.create(request)
    }
}
