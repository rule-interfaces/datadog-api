public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_19
public import Datadog_Types_23

extension Datadog.Path.V2.SecurityMonitoring.Configuration {
    public struct IntegrationConfigStep: Sendable {
        package let contract: DatadogContracts.API
        package let integrationConfigId: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration {
    public func integrationConfig(_ integrationConfigId: String) -> Datadog.Path.V2.SecurityMonitoring.Configuration.IntegrationConfigStep {
        .init(contract: contract, integrationConfigId: integrationConfigId)
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration.IntegrationConfigStep {
    public func get() async throws(Datadog.Failure) -> Datadog.SecurityMonitoringIntegrationConfigResponse {
        try await self.contract.v2.securityMonitoring.configuration.integrationConfig.get(integrationConfigId: self.integrationConfigId)
    }

    public func update(data: Datadog.SecurityMonitoringIntegrationConfigUpdateData) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringIntegrationConfigResponse {
        try await self.contract.v2.securityMonitoring.configuration.integrationConfig.update(
            integrationConfigId: self.integrationConfigId,
            DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.securityMonitoring.configuration.integrationConfig.delete(integrationConfigId: self.integrationConfigId) }

    public func validate() async throws(Datadog.Failure) {
        try await self.contract.v2.securityMonitoring.configuration.integrationConfig.validateIntegrationConfigId(integrationConfigId: self.integrationConfigId)
    }
}
