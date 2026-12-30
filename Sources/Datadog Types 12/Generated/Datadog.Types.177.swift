public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NebiusCloudIntegrationAccountSettingsUpdate: Hashable, Sendable, JSON.Coded {
        public var accountTags: [String]?
        public var metricsConfig: Datadog.NebiusCloudIntegrationAccountMetricsConfigUpdate?
        public var tenantId: String?

        public init(accountTags: [String]? = nil, metricsConfig: Datadog.NebiusCloudIntegrationAccountMetricsConfigUpdate? = nil, tenantId: String? = nil) {
            self.accountTags = accountTags
            self.metricsConfig = metricsConfig
            self.tenantId = tenantId
        }
    }
}
