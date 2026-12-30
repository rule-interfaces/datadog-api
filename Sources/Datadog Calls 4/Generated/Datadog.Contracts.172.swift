public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_14
public import Datadog_Types_19

extension Datadog.Path.V2.SecurityMonitoring.Configuration {
    public struct IntegrationType: Sendable {
        package let contract: DatadogContracts.API
        package let integrationType: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration {
    public func integrationType(_ integrationType: String) -> Datadog.Path.V2.SecurityMonitoring.Configuration.IntegrationType { .init(contract: contract, integrationType: integrationType) }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration.IntegrationType {
    public func activate(data: Datadog.SecurityMonitoringIntegrationActivateData? = nil) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringIntegrationConfigResponse {
        try await self.contract.v2.securityMonitoring.configuration.integrationConfig.activate(
            integrationType: self.integrationType,
            DatadogContracts2.V2.SecurityMonitoring.Configuration.IntegrationConfig.Request.Activate(data: data)
        )
    }

    public func deactivate() async throws(Datadog.Failure) -> Datadog.SecurityMonitoringIntegrationConfigResponse {
        try await self.contract.v2.securityMonitoring.configuration.integrationConfig.deactivate(integrationType: self.integrationType)
    }
}
