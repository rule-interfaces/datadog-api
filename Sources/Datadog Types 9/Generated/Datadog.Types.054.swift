public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureAccount: Hashable, Sendable, JSON.Coded {
        public var appServicePlanFilters: String?
        public var automute: Bool?
        public var clientId: String?
        public var clientSecret: String?
        public var containerAppFilters: String?
        public var cspmEnabled: Bool?
        public var customMetricsEnabled: Bool?
        public var errors: [String]?
        public var hostFilters: String?
        public var metricsEnabled: Bool?
        public var metricsEnabledDefault: Bool?
        public var newClientId: String?
        public var newTenantName: String?
        public var resourceCollectionEnabled: Bool?
        public var resourceProviderConfigs: [Datadog.ResourceProviderConfig]?
        public var secretlessAuthEnabled: Bool?
        public var tenantName: String?
        public var usageMetricsEnabled: Bool?

        public init(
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
        ) {
            self.appServicePlanFilters = appServicePlanFilters
            self.automute = automute
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.containerAppFilters = containerAppFilters
            self.cspmEnabled = cspmEnabled
            self.customMetricsEnabled = customMetricsEnabled
            self.errors = errors
            self.hostFilters = hostFilters
            self.metricsEnabled = metricsEnabled
            self.metricsEnabledDefault = metricsEnabledDefault
            self.newClientId = newClientId
            self.newTenantName = newTenantName
            self.resourceCollectionEnabled = resourceCollectionEnabled
            self.resourceProviderConfigs = resourceProviderConfigs
            self.secretlessAuthEnabled = secretlessAuthEnabled
            self.tenantName = tenantName
            self.usageMetricsEnabled = usageMetricsEnabled
        }
    }
}
