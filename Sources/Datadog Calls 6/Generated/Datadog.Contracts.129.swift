public import Datadog_Calls_1
import Datadog_Contracts_22
public import Datadog_Types_6
public import Datadog_Types_9
public import JSON

extension Datadog.Path.V1.Integration {
    public struct Azure: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Integration {
    public var azure: Datadog.Path.V1.Integration.Azure { .init(contract: contract) }
}

extension Datadog.Path.V1.Integration.Azure {
    public func list() async throws(Datadog.Failure) -> [Datadog.AzureAccount] { try await self.contract.v1.integration.azure.list() }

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
        try await self.contract.v1.integration.azure.create(
            DatadogContracts22.V1.Integration.Azure.Request.Create(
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

    public func update(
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
        try await self.contract.v1.integration.azure.update(
            DatadogContracts22.V1.Integration.Azure.Request.Update(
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

    public func delete(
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
        try await self.contract.v1.integration.azure.delete(
            DatadogContracts22.V1.Integration.Azure.Request.Delete(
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
