public import Datadog_Types
public import Datadog_Types_6
public import Datadog_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts22.V1.Integration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Azure: Azure.Interface, Sendable {
        public protocol Interface {
            var hostFilters: DatadogContracts22.V1.Integration.Azure.HostFilters { get }
            func list() async throws(Datadog.Failure) -> [Datadog.AzureAccount]
            func create(_ request: DatadogContracts22.V1.Integration.Azure.Request.Create) async throws(Datadog.Failure) -> JSON
            func update(_ request: DatadogContracts22.V1.Integration.Azure.Request.Update) async throws(Datadog.Failure) -> JSON
            func delete(_ request: DatadogContracts22.V1.Integration.Azure.Request.Delete) async throws(Datadog.Failure) -> JSON
        }
    }
}

extension DatadogContracts22.V1.Integration.Azure: HTTP.Interface {}

extension DatadogContracts22.V1.Integration.Azure.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/integration/azure"
    }
}

extension DatadogContracts22.V1.Integration.Azure.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/integration/azure"
        HTTP.Body.json(DatadogContracts22.V1.Integration.Azure.Request.Create.self)
    }
}

extension DatadogContracts22.V1.Integration.Azure.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/integration/azure"
        HTTP.Body.json(DatadogContracts22.V1.Integration.Azure.Request.Update.self)
    }
}

extension DatadogContracts22.V1.Integration.Azure.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/integration/azure"
        HTTP.Body.json(DatadogContracts22.V1.Integration.Azure.Request.Delete.self)
    }
}

extension DatadogContracts22.V1.Integration.Azure {
    public enum Request {}
}

extension DatadogContracts22.V1.Integration.Azure.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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

extension DatadogContracts22.V1.Integration.Azure.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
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

extension DatadogContracts22.V1.Integration.Azure.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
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
