public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GCPSTSServiceAccountAttributes: Hashable, Sendable, JSON.Coded {
        public var accountTags: [String]?
        public var automute: Bool?
        public var clientEmail: String?
        public var cloudRunRevisionFilters: [String]?
        public var hostFilters: [String]?
        public var isCspmEnabled: Bool?
        public var isGlobalLocationEnabled: Bool?
        public var isOrgFolderResourceCollectionEnabled: Bool?
        public var isPerProjectQuotaEnabled: Bool?
        public var isResourceChangeCollectionEnabled: Bool?
        public var isSecurityCommandCenterEnabled: Bool?
        public var metricNamespaceConfigs: [Datadog.GCPMetricNamespaceConfig]?
        public var monitoredResourceConfigs: [Datadog.GCPMonitoredResourceConfig]?
        public var projectFilterConfigs: [Datadog.GCPProjectFilterConfig]?
        public var regionFilterConfigs: [String]?
        public var resourceCollectionEnabled: Bool?

        public init(
            accountTags: [String]? = nil,
            automute: Bool? = nil,
            clientEmail: String? = nil,
            cloudRunRevisionFilters: [String]? = nil,
            hostFilters: [String]? = nil,
            isCspmEnabled: Bool? = nil,
            isGlobalLocationEnabled: Bool? = nil,
            isOrgFolderResourceCollectionEnabled: Bool? = nil,
            isPerProjectQuotaEnabled: Bool? = nil,
            isResourceChangeCollectionEnabled: Bool? = nil,
            isSecurityCommandCenterEnabled: Bool? = nil,
            metricNamespaceConfigs: [Datadog.GCPMetricNamespaceConfig]? = nil,
            monitoredResourceConfigs: [Datadog.GCPMonitoredResourceConfig]? = nil,
            projectFilterConfigs: [Datadog.GCPProjectFilterConfig]? = nil,
            regionFilterConfigs: [String]? = nil,
            resourceCollectionEnabled: Bool? = nil
        ) {
            self.accountTags = accountTags
            self.automute = automute
            self.clientEmail = clientEmail
            self.cloudRunRevisionFilters = cloudRunRevisionFilters
            self.hostFilters = hostFilters
            self.isCspmEnabled = isCspmEnabled
            self.isGlobalLocationEnabled = isGlobalLocationEnabled
            self.isOrgFolderResourceCollectionEnabled = isOrgFolderResourceCollectionEnabled
            self.isPerProjectQuotaEnabled = isPerProjectQuotaEnabled
            self.isResourceChangeCollectionEnabled = isResourceChangeCollectionEnabled
            self.isSecurityCommandCenterEnabled = isSecurityCommandCenterEnabled
            self.metricNamespaceConfigs = metricNamespaceConfigs
            self.monitoredResourceConfigs = monitoredResourceConfigs
            self.projectFilterConfigs = projectFilterConfigs
            self.regionFilterConfigs = regionFilterConfigs
            self.resourceCollectionEnabled = resourceCollectionEnabled
        }
    }
}
