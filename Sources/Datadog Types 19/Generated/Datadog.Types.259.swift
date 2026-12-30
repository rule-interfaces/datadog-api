import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnowflakeIntegrationDataflowsResponse: Hashable, Sendable, JSON.Coded {
        @Named("snowflake-account-usage-metrics")
        public var snowflakeAccountUsageMetrics: Datadog.SnowflakeAccountUsageMetricsIntegrationDataflowResponse?
        @Named("snowflake-cloud-cost-metrics")
        public var snowflakeCloudCostMetrics: Datadog.SnowflakeCloudCostMetricsIntegrationDataflowResponse?
        @Named("snowflake-data-observability-quality-monitoring")
        public var snowflakeDataObservabilityQualityMonitoring: Datadog.SnowflakeDataObservabilityQualityMonitoringIntegrationDataflowResponse?
        @Named("snowflake-event-table-logs")
        public var snowflakeEventTableLogs: Datadog.SnowflakeEventTableLogsIntegrationDataflowResponse?
        @Named("snowflake-organization-usage-metrics")
        public var snowflakeOrganizationUsageMetrics: Datadog.SnowflakeOrganizationUsageMetricsIntegrationDataflowResponse?
        @Named("snowflake-query-history-logs")
        public var snowflakeQueryHistoryLogs: Datadog.SnowflakeQueryHistoryLogsIntegrationDataflowResponse?
        @Named("snowflake-security-logs")
        public var snowflakeSecurityLogs: Datadog.SnowflakeSecurityLogsIntegrationDataflowResponse?
        @Named("snowflake-task-history-logs")
        public var snowflakeTaskHistoryLogs: Datadog.SnowflakeTaskHistoryLogsIntegrationDataflowResponse?

        public init(
            snowflakeAccountUsageMetrics: Datadog.SnowflakeAccountUsageMetricsIntegrationDataflowResponse? = nil,
            snowflakeCloudCostMetrics: Datadog.SnowflakeCloudCostMetricsIntegrationDataflowResponse? = nil,
            snowflakeDataObservabilityQualityMonitoring: Datadog.SnowflakeDataObservabilityQualityMonitoringIntegrationDataflowResponse? = nil,
            snowflakeEventTableLogs: Datadog.SnowflakeEventTableLogsIntegrationDataflowResponse? = nil,
            snowflakeOrganizationUsageMetrics: Datadog.SnowflakeOrganizationUsageMetricsIntegrationDataflowResponse? = nil,
            snowflakeQueryHistoryLogs: Datadog.SnowflakeQueryHistoryLogsIntegrationDataflowResponse? = nil,
            snowflakeSecurityLogs: Datadog.SnowflakeSecurityLogsIntegrationDataflowResponse? = nil,
            snowflakeTaskHistoryLogs: Datadog.SnowflakeTaskHistoryLogsIntegrationDataflowResponse? = nil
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
