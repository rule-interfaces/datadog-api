public import Datadog_Types
public import Datadog_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts22.V1.Integration.Azure {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HostFilters: HostFilters.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts22.V1.Integration.Azure.HostFilters.Request.Create) async throws(Datadog.Failure) -> JSON
        }
    }
}

extension DatadogContracts22.V1.Integration.Azure.HostFilters: HTTP.Interface {}

extension DatadogContracts22.V1.Integration.Azure.HostFilters.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/integration/azure/host_filters"
        HTTP.Body.json(DatadogContracts22.V1.Integration.Azure.HostFilters.Request.Create.self)
    }
}

extension DatadogContracts22.V1.Integration.Azure.HostFilters {
    public enum Request {}
}

extension DatadogContracts22.V1.Integration.Azure.HostFilters.Request {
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
