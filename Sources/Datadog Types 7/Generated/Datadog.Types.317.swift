import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnowflakeOrganizationUsageMetricsIntegrationDataflowSettingsResponse: Hashable, Sendable, JSON.Coded {
        @Named("organization_usage_metrics_aggregate_last_24h")
        public var organizationUsageMetricsAggregateLast24H: Bool?

        public init(organizationUsageMetricsAggregateLast24H: Bool? = nil) {
            self.organizationUsageMetricsAggregateLast24H = organizationUsageMetricsAggregateLast24H
        }
    }
}
