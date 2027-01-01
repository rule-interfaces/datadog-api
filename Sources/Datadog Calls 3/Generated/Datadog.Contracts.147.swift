public import Datadog_Calls_1
public import Datadog_Contracts_11
public import Datadog_Types_19
public import Datadog_Types_23

extension Datadog.Path.V2.SecurityMonitoring.Configuration {
    public struct IntegrationConfig: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration {
    public var integrationConfig: Datadog.Path.V2.SecurityMonitoring.Configuration.IntegrationConfig { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration.IntegrationConfig {
    public func list(
        filterIntegrationType: DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Request.ListQuery.FilterIntegrationType? = nil
    ) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringIntegrationConfigsResponse {
        try await self.contract.v2.securityMonitoring.configuration.integrationConfig.list(
            DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Request.ListQuery(filterIntegrationType: filterIntegrationType)
        )
    }

    public func create(data: Datadog.SecurityMonitoringIntegrationConfigCreateData) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringIntegrationConfigResponse {
        try await self.contract.v2.securityMonitoring.configuration.integrationConfig.create(DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Request.Create(data: data))
    }
}
