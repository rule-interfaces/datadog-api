import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnowflakeIntegrationDataflowsRequest: Hashable, Sendable, JSON.Coded {
        @Named("snowflake-account-usage-metrics")
        public var snowflakeAccountUsageMetrics: Datadog.SnowflakeAccountUsageMetricsIntegrationDataflowRequest?
        @Named("snowflake-cloud-cost-metrics")
        public var snowflakeCloudCostMetrics: Datadog.SnowflakeCloudCostMetricsIntegrationDataflowRequest?
        @Named("snowflake-data-observability-quality-monitoring")
        public var snowflakeDataObservabilityQualityMonitoring: Datadog.SnowflakeDataObservabilityQualityMonitoringIntegrationDataflowRequest?
        @Named("snowflake-event-table-logs")
        public var snowflakeEventTableLogs: Datadog.SnowflakeEventTableLogsIntegrationDataflowRequest?
        @Named("snowflake-organization-usage-metrics")
        public var snowflakeOrganizationUsageMetrics: Datadog.SnowflakeOrganizationUsageMetricsIntegrationDataflowRequest?
        @Named("snowflake-query-history-logs")
        public var snowflakeQueryHistoryLogs: Datadog.SnowflakeQueryHistoryLogsIntegrationDataflowRequest?
        @Named("snowflake-security-logs")
        public var snowflakeSecurityLogs: Datadog.SnowflakeSecurityLogsIntegrationDataflowRequest?
        @Named("snowflake-task-history-logs")
        public var snowflakeTaskHistoryLogs: Datadog.SnowflakeTaskHistoryLogsIntegrationDataflowRequest?

        public init(
            snowflakeAccountUsageMetrics: Datadog.SnowflakeAccountUsageMetricsIntegrationDataflowRequest? = nil,
            snowflakeCloudCostMetrics: Datadog.SnowflakeCloudCostMetricsIntegrationDataflowRequest? = nil,
            snowflakeDataObservabilityQualityMonitoring: Datadog.SnowflakeDataObservabilityQualityMonitoringIntegrationDataflowRequest? = nil,
            snowflakeEventTableLogs: Datadog.SnowflakeEventTableLogsIntegrationDataflowRequest? = nil,
            snowflakeOrganizationUsageMetrics: Datadog.SnowflakeOrganizationUsageMetricsIntegrationDataflowRequest? = nil,
            snowflakeQueryHistoryLogs: Datadog.SnowflakeQueryHistoryLogsIntegrationDataflowRequest? = nil,
            snowflakeSecurityLogs: Datadog.SnowflakeSecurityLogsIntegrationDataflowRequest? = nil,
            snowflakeTaskHistoryLogs: Datadog.SnowflakeTaskHistoryLogsIntegrationDataflowRequest? = nil
        ) {
            self.snowflakeAccountUsageMetrics = snowflakeAccountUsageMetrics
            self.snowflakeCloudCostMetrics = snowflakeCloudCostMetrics
            self.snowflakeDataObservabilityQualityMonitoring = snowflakeDataObservabilityQualityMonitoring
            self.snowflakeEventTableLogs = snowflakeEventTableLogs
            self.snowflakeOrganizationUsageMetrics = snowflakeOrganizationUsageMetrics
            self.snowflakeQueryHistoryLogs = snowflakeQueryHistoryLogs
            self.snowflakeSecurityLogs = snowflakeSecurityLogs
            self.snowflakeTaskHistoryLogs = snowflakeTaskHistoryLogs
        }
    }
}
