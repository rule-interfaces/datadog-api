public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_6
public import JSON

extension Datadog.Path.V1.Integration.Azure {
    public struct HostFilters: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Integration.Azure {
    public var hostFilters: Datadog.Path.V1.Integration.Azure.HostFilters { .init(contract: contract) }
}

extension Datadog.Path.V1.Integration.Azure.HostFilters {
    public func create(
        appServicePlanFilters: String? = nil,
        automute: Bool? = nil,
        clientId: String? = nil,
        clientSecret: String? = nil,
        containerAppFilters: String? = nil,
        cspmEnabled: Bool? = nil,
        customMetricsEnabled: Bool? = nil,
        errors: [String]? = nil,
        hostFilters: String? = nil,
        metricsEnabled: Bool? = nil,
        metricsEnabledDefault: Bool? = nil,
        newClientId: String? = nil,
        newTenantName: String? = nil,
        resourceCollectionEnabled: Bool? = nil,
        resourceProviderConfigs: [Datadog.ResourceProviderConfig]? = nil,
        secretlessAuthEnabled: Bool? = nil,
        tenantName: String? = nil,
        usageMetricsEnabled: Bool? = nil
    ) async throws(Datadog.Failure) -> JSON {
        try await self.contract.v1.integration.azure.hostFilters.create(
            DatadogContracts14.V1.Integration.Azure.HostFilters.Request.Create(
                appServicePlanFilters: appServicePlanFilters,
                automute: automute,
                clientId: clientId,
                clientSecret: clientSecret,
                containerAppFilters: containerAppFilters,
                cspmEnabled: cspmEnabled,
                customMetricsEnabled: customMetricsEnabled,
                errors: errors,
                hostFilters: hostFilters,
                metricsEnabled: metricsEnabled,
                metricsEnabledDefault: metricsEnabledDefault,
                newClientId: newClientId,
                newTenantName: newTenantName,
                resourceCollectionEnabled: resourceCollectionEnabled,
                resourceProviderConfigs: resourceProviderConfigs,
                secretlessAuthEnabled: secretlessAuthEnabled,
                tenantName: tenantName,
                usageMetricsEnabled: usageMetricsEnabled
            )
        )
    }
}
