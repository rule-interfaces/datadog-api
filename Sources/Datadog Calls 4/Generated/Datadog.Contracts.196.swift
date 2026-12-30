public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_23

extension Datadog.Path.V2.SecurityMonitoring.Rules {
    public struct Validation: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Rules {
    public var validation: Datadog.Path.V2.SecurityMonitoring.Rules.Validation { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.Rules.Validation {
    public func create(_ request: Datadog.SecurityMonitoringRuleValidatePayload) async throws(Datadog.Failure) { try await self.contract.v2.securityMonitoring.rules.validation.create(request) }
}
