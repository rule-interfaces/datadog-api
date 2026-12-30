public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NebiusCloudIntegrationAccountSettingsRequest: Hashable, Sendable, JSON.Coded {
        public var tenantId: String
        public var accountTags: [String]?
        public var metricsConfig: Datadog.NebiusCloudIntegrationAccountMetricsConfigRequest?

        public init(tenantId: String, accountTags: [String]? = nil, metricsConfig: Datadog.NebiusCloudIntegrationAccountMetricsConfigRequest? = nil) {
            self.tenantId = tenantId
            self.accountTags = accountTags
            self.metricsConfig = metricsConfig
        }
    }
}
