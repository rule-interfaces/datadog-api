public import Coder
public import Datadog_Types
public import Datadog_Types_18
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339

extension DatadogContracts24.V1.Usage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MonthlyAttribution: MonthlyAttribution.Interface, Sendable {
        public protocol Interface {
            func get(_ query: DatadogContracts24.V1.Usage.MonthlyAttribution.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.MonthlyUsageAttributionResponse
        }
    }
}

extension DatadogContracts24.V1.Usage.MonthlyAttribution: HTTP.Interface {}

extension DatadogContracts24.V1.Usage.MonthlyAttribution.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/usage/monthly-attribution"
        HTTP.Query.form(DatadogContracts24.V1.Usage.MonthlyAttribution.Request.GetQuery.self)
    }
}

extension DatadogContracts24.V1.Usage.MonthlyAttribution {
    public enum Request {}
}

extension DatadogContracts24.V1.Usage.MonthlyAttribution.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var startMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var fields: DatadogContracts24.V1.Usage.MonthlyAttribution.Request.GetQuery.FieldsValue
        public var endMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sortDirection: DatadogContracts24.V1.Usage.MonthlyAttribution.Request.GetQuery.SortDirection?
        public var sortName: DatadogContracts24.V1.Usage.MonthlyAttribution.Request.GetQuery.SortName?
        public var tagBreakdownKeys: String?
        public var nextRecordId: String?
        public var includeDescendants: Bool?

        public init(
            startMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            fields: DatadogContracts24.V1.Usage.MonthlyAttribution.Request.GetQuery.FieldsValue,
            endMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sortDirection: DatadogContracts24.V1.Usage.MonthlyAttribution.Request.GetQuery.SortDirection? = nil,
            sortName: DatadogContracts24.V1.Usage.MonthlyAttribution.Request.GetQuery.SortName? = nil,
            tagBreakdownKeys: String? = nil,
            nextRecordId: String? = nil,
            includeDescendants: Bool? = nil
        ) {
            self.startMonth = startMonth
            self.fields = fields
            self.endMonth = endMonth
            self.sortDirection = sortDirection
            self.sortName = sortName
            self.tagBreakdownKeys = tagBreakdownKeys
            self.nextRecordId = nextRecordId
            self.includeDescendants = includeDescendants
        }
    }
}

extension DatadogContracts24.V1.Usage.MonthlyAttribution.Request.GetQuery.FieldsValue {
    public var description: String { rawValue }
}

extension DatadogContracts24.V1.Usage.MonthlyAttribution.Request.GetQuery.SortDirection {
    public var description: String { rawValue }
}

extension DatadogContracts24.V1.Usage.MonthlyAttribution.Request.GetQuery.SortName {
    public var description: String { rawValue }
}

extension DatadogContracts24.V1.Usage.MonthlyAttribution.Request.GetQuery {
    public enum FieldsValue: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case apiUsage = "api_usage"
        case apiPercentage = "api_percentage"
        case apmFargateUsage = "apm_fargate_usage"
        case apmFargatePercentage = "apm_fargate_percentage"
        case appsecFargateUsage = "appsec_fargate_usage"
        case appsecFargatePercentage = "appsec_fargate_percentage"
        case apmHostUsage = "apm_host_usage"
        case apmHostPercentage = "apm_host_percentage"
        case apmUsmUsage = "apm_usm_usage"
        case apmUsmPercentage = "apm_usm_percentage"
        case appsecUsage = "appsec_usage"
        case appsecPercentage = "appsec_percentage"
        case asmServerlessTracedInvocationsUsage = "asm_serverless_traced_invocations_usage"
        case asmServerlessTracedInvocationsPercentage = "asm_serverless_traced_invocations_percentage"
        case bitsAiInvestigationsUsage = "bits_ai_investigations_usage"
        case bitsAiInvestigationsPercentage = "bits_ai_investigations_percentage"
        case browserUsage = "browser_usage"
        case browserPercentage = "browser_percentage"
        case ciVisibilityItrUsage = "ci_visibility_itr_usage"
        case ciVisibilityItrPercentage = "ci_visibility_itr_percentage"
        case cloudSiemUsage = "cloud_siem_usage"
        case cloudSiemPercentage = "cloud_siem_percentage"
        case codeSecurityHostUsage = "code_security_host_usage"
        case codeSecurityHostPercentage = "code_security_host_percentage"
        case containerExclAgentUsage = "container_excl_agent_usage"
        case containerExclAgentPercentage = "container_excl_agent_percentage"
        case containerUsage = "container_usage"
        case containerPercentage = "container_percentage"
        case cspmContainersPercentage = "cspm_containers_percentage"
        case cspmContainersUsage = "cspm_containers_usage"
        case cspmHostsPercentage = "cspm_hosts_percentage"
        case cspmHostsUsage = "cspm_hosts_usage"
        case customTimeseriesUsage = "custom_timeseries_usage"
        case customTimeseriesPercentage = "custom_timeseries_percentage"
        case customIngestedTimeseriesUsage = "custom_ingested_timeseries_usage"
        case customIngestedTimeseriesPercentage = "custom_ingested_timeseries_percentage"
        case cwsContainersPercentage = "cws_containers_percentage"
        case cwsContainersUsage = "cws_containers_usage"
        case cwsFargateTaskPercentage = "cws_fargate_task_percentage"
        case cwsFargateTaskUsage = "cws_fargate_task_usage"
        case cwsHostsPercentage = "cws_hosts_percentage"
        case cwsHostsUsage = "cws_hosts_usage"
        case dataJobsMonitoringUsage = "data_jobs_monitoring_usage"
        case dataJobsMonitoringPercentage = "data_jobs_monitoring_percentage"
        case dataStreamMonitoringUsage = "data_stream_monitoring_usage"
        case dataStreamMonitoringPercentage = "data_stream_monitoring_percentage"
        case dbmHostsPercentage = "dbm_hosts_percentage"
        case dbmHostsUsage = "dbm_hosts_usage"
        case dbmQueriesPercentage = "dbm_queries_percentage"
        case dbmQueriesUsage = "dbm_queries_usage"
        case errorTrackingUsage = "error_tracking_usage"
        case errorTrackingPercentage = "error_tracking_percentage"
        case estimatedIndexedSpansUsage = "estimated_indexed_spans_usage"
        case estimatedIndexedSpansPercentage = "estimated_indexed_spans_percentage"
        case estimatedIngestedSpansUsage = "estimated_ingested_spans_usage"
        case estimatedIngestedSpansPercentage = "estimated_ingested_spans_percentage"
        case fargateUsage = "fargate_usage"
        case fargatePercentage = "fargate_percentage"
        case flexLogsStarterUsage = "flex_logs_starter_usage"
        case flexLogsStarterPercentage = "flex_logs_starter_percentage"
        case flexStoredLogsUsage = "flex_stored_logs_usage"
        case flexStoredLogsPercentage = "flex_stored_logs_percentage"
        case functionsUsage = "functions_usage"
        case functionsPercentage = "functions_percentage"
        case incidentManagementMonthlyActiveUsersUsage = "incident_management_monthly_active_users_usage"
        case incidentManagementMonthlyActiveUsersPercentage = "incident_management_monthly_active_users_percentage"
        case infraHostUsage = "infra_host_usage"
        case infraHostPercentage = "infra_host_percentage"
        case infraHostBasicUsage = "infra_host_basic_usage"
        case infraHostBasicPercentage = "infra_host_basic_percentage"
        case invocationsUsage = "invocations_usage"
        case invocationsPercentage = "invocations_percentage"
        case lambdaTracedInvocationsUsage = "lambda_traced_invocations_usage"
        case lambdaTracedInvocationsPercentage = "lambda_traced_invocations_percentage"
        case llmObservabilityUsage = "llm_observability_usage"
        case llmObservabilityPercentage = "llm_observability_percentage"
        case llmSpansUsage = "llm_spans_usage"
        case llmSpansPercentage = "llm_spans_percentage"
        case mobileAppTestingPercentage = "mobile_app_testing_percentage"
        case mobileAppTestingUsage = "mobile_app_testing_usage"
        case ndmNetflowUsage = "ndm_netflow_usage"
        case ndmNetflowPercentage = "ndm_netflow_percentage"
        case networkDeviceWirelessUsage = "network_device_wireless_usage"
        case networkDeviceWirelessPercentage = "network_device_wireless_percentage"
        case npmHostUsage = "npm_host_usage"
        case npmHostPercentage = "npm_host_percentage"
        case obsPipelineBytesUsage = "obs_pipeline_bytes_usage"
        case obsPipelineBytesPercentage = "obs_pipeline_bytes_percentage"
        case obsPipelinesVcpuUsage = "obs_pipelines_vcpu_usage"
        case obsPipelinesVcpuPercentage = "obs_pipelines_vcpu_percentage"
        case onlineArchiveUsage = "online_archive_usage"
        case onlineArchivePercentage = "online_archive_percentage"
        case productAnalyticsSessionUsage = "product_analytics_session_usage"
        case productAnalyticsSessionPercentage = "product_analytics_session_percentage"
        case profiledContainerUsage = "profiled_container_usage"
        case profiledContainerPercentage = "profiled_container_percentage"
        case profiledFargateUsage = "profiled_fargate_usage"
        case profiledFargatePercentage = "profiled_fargate_percentage"
        case profiledHostUsage = "profiled_host_usage"
        case profiledHostPercentage = "profiled_host_percentage"
        case publishedAppUsage = "published_app_usage"
        case publishedAppPercentage = "published_app_percentage"
        case serverlessAppsUsage = "serverless_apps_usage"
        case serverlessAppsPercentage = "serverless_apps_percentage"
        case serverlessAppsApmUsage = "serverless_apps_apm_usage"
        case serverlessAppsApmPercentage = "serverless_apps_apm_percentage"
        case snmpUsage = "snmp_usage"
        case snmpPercentage = "snmp_percentage"
        case universalServiceMonitoringUsage = "universal_service_monitoring_usage"
        case universalServiceMonitoringPercentage = "universal_service_monitoring_percentage"
        case vulnManagementHostsUsage = "vuln_management_hosts_usage"
        case vulnManagementHostsPercentage = "vuln_management_hosts_percentage"
        case sdsScannedBytesUsage = "sds_scanned_bytes_usage"
        case sdsScannedBytesPercentage = "sds_scanned_bytes_percentage"
        case ciTestIndexedSpansUsage = "ci_test_indexed_spans_usage"
        case ciTestIndexedSpansPercentage = "ci_test_indexed_spans_percentage"
        case ingestedLogsBytesUsage = "ingested_logs_bytes_usage"
        case ingestedLogsBytesPercentage = "ingested_logs_bytes_percentage"
        case ciPipelineIndexedSpansUsage = "ci_pipeline_indexed_spans_usage"
        case ciPipelineIndexedSpansPercentage = "ci_pipeline_indexed_spans_percentage"
        case indexedSpansUsage = "indexed_spans_usage"
        case indexedSpansPercentage = "indexed_spans_percentage"
        case customEventUsage = "custom_event_usage"
        case customEventPercentage = "custom_event_percentage"
        case logsIndexedCustomRetentionUsage = "logs_indexed_custom_retention_usage"
        case logsIndexedCustomRetentionPercentage = "logs_indexed_custom_retention_percentage"
        case logsIndexed360DayUsage = "logs_indexed_360day_usage"
        case logsIndexed360DayPercentage = "logs_indexed_360day_percentage"
        case logsIndexed180DayUsage = "logs_indexed_180day_usage"
        case logsIndexed180DayPercentage = "logs_indexed_180day_percentage"
        case logsIndexed90DayUsage = "logs_indexed_90day_usage"
        case logsIndexed90DayPercentage = "logs_indexed_90day_percentage"
        case logsIndexed60DayUsage = "logs_indexed_60day_usage"
        case logsIndexed60DayPercentage = "logs_indexed_60day_percentage"
        case logsIndexed45DayUsage = "logs_indexed_45day_usage"
        case logsIndexed45DayPercentage = "logs_indexed_45day_percentage"
        case logsIndexed30DayUsage = "logs_indexed_30day_usage"
        case logsIndexed30DayPercentage = "logs_indexed_30day_percentage"
        case logsIndexed15DayUsage = "logs_indexed_15day_usage"
        case logsIndexed15DayPercentage = "logs_indexed_15day_percentage"
        case logsIndexed7DayUsage = "logs_indexed_7day_usage"
        case logsIndexed7DayPercentage = "logs_indexed_7day_percentage"
        case logsIndexed3DayUsage = "logs_indexed_3day_usage"
        case logsIndexed3DayPercentage = "logs_indexed_3day_percentage"
        case logsIndexed1DayUsage = "logs_indexed_1day_usage"
        case logsIndexed1DayPercentage = "logs_indexed_1day_percentage"
        case rumIngestedUsage = "rum_ingested_usage"
        case rumIngestedPercentage = "rum_ingested_percentage"
        case rumInvestigateUsage = "rum_investigate_usage"
        case rumInvestigatePercentage = "rum_investigate_percentage"
        case rumReplaySessionsUsage = "rum_replay_sessions_usage"
        case rumReplaySessionsPercentage = "rum_replay_sessions_percentage"
        case rumSessionReplayAddOnUsage = "rum_session_replay_add_on_usage"
        case rumSessionReplayAddOnPercentage = "rum_session_replay_add_on_percentage"
        case rumBrowserMobileSessionsUsage = "rum_browser_mobile_sessions_usage"
        case rumBrowserMobileSessionsPercentage = "rum_browser_mobile_sessions_percentage"
        case ingestedSpansBytesUsage = "ingested_spans_bytes_usage"
        case ingestedSpansBytesPercentage = "ingested_spans_bytes_percentage"
        case siem12MoRetentionUsage = "siem_12mo_retention_usage"
        case siem12MoRetentionPercentage = "siem_12mo_retention_percentage"
        case siem6MoRetentionUsage = "siem_6mo_retention_usage"
        case siem6MoRetentionPercentage = "siem_6mo_retention_percentage"
        case siemAnalyzedLogsAddOnUsage = "siem_analyzed_logs_add_on_usage"
        case siemAnalyzedLogsAddOnPercentage = "siem_analyzed_logs_add_on_percentage"
        case siemIngestedBytesUsage = "siem_ingested_bytes_usage"
        case siemIngestedBytesPercentage = "siem_ingested_bytes_percentage"
        case workflowExecutionsUsage = "workflow_executions_usage"
        case workflowExecutionsPercentage = "workflow_executions_percentage"
        case scaFargateUsage = "sca_fargate_usage"
        case scaFargatePercentage = "sca_fargate_percentage"
        case empty = "*"
    }
}

extension DatadogContracts24.V1.Usage.MonthlyAttribution.Request.GetQuery {
    public enum SortDirection: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case desc
        case asc
    }
}

extension DatadogContracts24.V1.Usage.MonthlyAttribution.Request.GetQuery {
    public enum SortName: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case apiUsage = "api_usage"
        case apiPercentage = "api_percentage"
        case apmFargateUsage = "apm_fargate_usage"
        case apmFargatePercentage = "apm_fargate_percentage"
        case appsecFargateUsage = "appsec_fargate_usage"
        case appsecFargatePercentage = "appsec_fargate_percentage"
        case apmHostUsage = "apm_host_usage"
        case apmHostPercentage = "apm_host_percentage"
        case apmUsmUsage = "apm_usm_usage"
        case apmUsmPercentage = "apm_usm_percentage"
        case appsecUsage = "appsec_usage"
        case appsecPercentage = "appsec_percentage"
        case asmServerlessTracedInvocationsUsage = "asm_serverless_traced_invocations_usage"
        case asmServerlessTracedInvocationsPercentage = "asm_serverless_traced_invocations_percentage"
        case bitsAiInvestigationsUsage = "bits_ai_investigations_usage"
        case bitsAiInvestigationsPercentage = "bits_ai_investigations_percentage"
        case browserUsage = "browser_usage"
        case browserPercentage = "browser_percentage"
        case ciVisibilityItrUsage = "ci_visibility_itr_usage"
        case ciVisibilityItrPercentage = "ci_visibility_itr_percentage"
        case cloudSiemUsage = "cloud_siem_usage"
        case cloudSiemPercentage = "cloud_siem_percentage"
        case codeSecurityHostUsage = "code_security_host_usage"
        case codeSecurityHostPercentage = "code_security_host_percentage"
        case containerExclAgentUsage = "container_excl_agent_usage"
        case containerExclAgentPercentage = "container_excl_agent_percentage"
        case containerUsage = "container_usage"
        case containerPercentage = "container_percentage"
        case cspmContainersPercentage = "cspm_containers_percentage"
        case cspmContainersUsage = "cspm_containers_usage"
        case cspmHostsPercentage = "cspm_hosts_percentage"
        case cspmHostsUsage = "cspm_hosts_usage"
        case customTimeseriesUsage = "custom_timeseries_usage"
        case customTimeseriesPercentage = "custom_timeseries_percentage"
        case customIngestedTimeseriesUsage = "custom_ingested_timeseries_usage"
        case customIngestedTimeseriesPercentage = "custom_ingested_timeseries_percentage"
        case cwsContainersPercentage = "cws_containers_percentage"
        case cwsContainersUsage = "cws_containers_usage"
        case cwsFargateTaskPercentage = "cws_fargate_task_percentage"
        case cwsFargateTaskUsage = "cws_fargate_task_usage"
        case cwsHostsPercentage = "cws_hosts_percentage"
        case cwsHostsUsage = "cws_hosts_usage"
        case dataJobsMonitoringUsage = "data_jobs_monitoring_usage"
        case dataJobsMonitoringPercentage = "data_jobs_monitoring_percentage"
        case dataStreamMonitoringUsage = "data_stream_monitoring_usage"
        case dataStreamMonitoringPercentage = "data_stream_monitoring_percentage"
        case dbmHostsPercentage = "dbm_hosts_percentage"
        case dbmHostsUsage = "dbm_hosts_usage"
        case dbmQueriesPercentage = "dbm_queries_percentage"
        case dbmQueriesUsage = "dbm_queries_usage"
        case errorTrackingUsage = "error_tracking_usage"
        case errorTrackingPercentage = "error_tracking_percentage"
        case estimatedIndexedSpansUsage = "estimated_indexed_spans_usage"
        case estimatedIndexedSpansPercentage = "estimated_indexed_spans_percentage"
        case estimatedIngestedSpansUsage = "estimated_ingested_spans_usage"
        case estimatedIngestedSpansPercentage = "estimated_ingested_spans_percentage"
        case fargateUsage = "fargate_usage"
        case fargatePercentage = "fargate_percentage"
        case flexLogsStarterUsage = "flex_logs_starter_usage"
        case flexLogsStarterPercentage = "flex_logs_starter_percentage"
        case flexStoredLogsUsage = "flex_stored_logs_usage"
        case flexStoredLogsPercentage = "flex_stored_logs_percentage"
        case functionsUsage = "functions_usage"
        case functionsPercentage = "functions_percentage"
        case incidentManagementMonthlyActiveUsersUsage = "incident_management_monthly_active_users_usage"
        case incidentManagementMonthlyActiveUsersPercentage = "incident_management_monthly_active_users_percentage"
        case infraHostUsage = "infra_host_usage"
        case infraHostPercentage = "infra_host_percentage"
        case infraHostBasicUsage = "infra_host_basic_usage"
        case infraHostBasicPercentage = "infra_host_basic_percentage"
        case invocationsUsage = "invocations_usage"
        case invocationsPercentage = "invocations_percentage"
        case lambdaTracedInvocationsUsage = "lambda_traced_invocations_usage"
        case lambdaTracedInvocationsPercentage = "lambda_traced_invocations_percentage"
        case llmObservabilityUsage = "llm_observability_usage"
        case llmObservabilityPercentage = "llm_observability_percentage"
        case llmSpansUsage = "llm_spans_usage"
        case llmSpansPercentage = "llm_spans_percentage"
        case mobileAppTestingPercentage = "mobile_app_testing_percentage"
        case mobileAppTestingUsage = "mobile_app_testing_usage"
        case ndmNetflowUsage = "ndm_netflow_usage"
        case ndmNetflowPercentage = "ndm_netflow_percentage"
        case networkDeviceWirelessUsage = "network_device_wireless_usage"
        case networkDeviceWirelessPercentage = "network_device_wireless_percentage"
        case npmHostUsage = "npm_host_usage"
        case npmHostPercentage = "npm_host_percentage"
        case obsPipelineBytesUsage = "obs_pipeline_bytes_usage"
        case obsPipelineBytesPercentage = "obs_pipeline_bytes_percentage"
        case obsPipelinesVcpuUsage = "obs_pipelines_vcpu_usage"
        case obsPipelinesVcpuPercentage = "obs_pipelines_vcpu_percentage"
        case onlineArchiveUsage = "online_archive_usage"
        case onlineArchivePercentage = "online_archive_percentage"
        case productAnalyticsSessionUsage = "product_analytics_session_usage"
        case productAnalyticsSessionPercentage = "product_analytics_session_percentage"
        case profiledContainerUsage = "profiled_container_usage"
        case profiledContainerPercentage = "profiled_container_percentage"
        case profiledFargateUsage = "profiled_fargate_usage"
        case profiledFargatePercentage = "profiled_fargate_percentage"
        case profiledHostUsage = "profiled_host_usage"
        case profiledHostPercentage = "profiled_host_percentage"
        case publishedAppUsage = "published_app_usage"
        case publishedAppPercentage = "published_app_percentage"
        case serverlessAppsUsage = "serverless_apps_usage"
        case serverlessAppsPercentage = "serverless_apps_percentage"
        case serverlessAppsApmUsage = "serverless_apps_apm_usage"
        case serverlessAppsApmPercentage = "serverless_apps_apm_percentage"
        case snmpUsage = "snmp_usage"
        case snmpPercentage = "snmp_percentage"
        case universalServiceMonitoringUsage = "universal_service_monitoring_usage"
        case universalServiceMonitoringPercentage = "universal_service_monitoring_percentage"
        case vulnManagementHostsUsage = "vuln_management_hosts_usage"
        case vulnManagementHostsPercentage = "vuln_management_hosts_percentage"
        case sdsScannedBytesUsage = "sds_scanned_bytes_usage"
        case sdsScannedBytesPercentage = "sds_scanned_bytes_percentage"
        case ciTestIndexedSpansUsage = "ci_test_indexed_spans_usage"
        case ciTestIndexedSpansPercentage = "ci_test_indexed_spans_percentage"
        case ingestedLogsBytesUsage = "ingested_logs_bytes_usage"
        case ingestedLogsBytesPercentage = "ingested_logs_bytes_percentage"
        case ciPipelineIndexedSpansUsage = "ci_pipeline_indexed_spans_usage"
        case ciPipelineIndexedSpansPercentage = "ci_pipeline_indexed_spans_percentage"
        case indexedSpansUsage = "indexed_spans_usage"
        case indexedSpansPercentage = "indexed_spans_percentage"
        case customEventUsage = "custom_event_usage"
        case customEventPercentage = "custom_event_percentage"
        case logsIndexedCustomRetentionUsage = "logs_indexed_custom_retention_usage"
        case logsIndexedCustomRetentionPercentage = "logs_indexed_custom_retention_percentage"
        case logsIndexed360DayUsage = "logs_indexed_360day_usage"
        case logsIndexed360DayPercentage = "logs_indexed_360day_percentage"
        case logsIndexed180DayUsage = "logs_indexed_180day_usage"
        case logsIndexed180DayPercentage = "logs_indexed_180day_percentage"
        case logsIndexed90DayUsage = "logs_indexed_90day_usage"
        case logsIndexed90DayPercentage = "logs_indexed_90day_percentage"
        case logsIndexed60DayUsage = "logs_indexed_60day_usage"
        case logsIndexed60DayPercentage = "logs_indexed_60day_percentage"
        case logsIndexed45DayUsage = "logs_indexed_45day_usage"
        case logsIndexed45DayPercentage = "logs_indexed_45day_percentage"
        case logsIndexed30DayUsage = "logs_indexed_30day_usage"
        case logsIndexed30DayPercentage = "logs_indexed_30day_percentage"
        case logsIndexed15DayUsage = "logs_indexed_15day_usage"
        case logsIndexed15DayPercentage = "logs_indexed_15day_percentage"
        case logsIndexed7DayUsage = "logs_indexed_7day_usage"
        case logsIndexed7DayPercentage = "logs_indexed_7day_percentage"
        case logsIndexed3DayUsage = "logs_indexed_3day_usage"
        case logsIndexed3DayPercentage = "logs_indexed_3day_percentage"
        case logsIndexed1DayUsage = "logs_indexed_1day_usage"
        case logsIndexed1DayPercentage = "logs_indexed_1day_percentage"
        case rumIngestedUsage = "rum_ingested_usage"
        case rumIngestedPercentage = "rum_ingested_percentage"
        case rumInvestigateUsage = "rum_investigate_usage"
        case rumInvestigatePercentage = "rum_investigate_percentage"
        case rumReplaySessionsUsage = "rum_replay_sessions_usage"
        case rumReplaySessionsPercentage = "rum_replay_sessions_percentage"
        case rumSessionReplayAddOnUsage = "rum_session_replay_add_on_usage"
        case rumSessionReplayAddOnPercentage = "rum_session_replay_add_on_percentage"
        case rumBrowserMobileSessionsUsage = "rum_browser_mobile_sessions_usage"
        case rumBrowserMobileSessionsPercentage = "rum_browser_mobile_sessions_percentage"
        case ingestedSpansBytesUsage = "ingested_spans_bytes_usage"
        case ingestedSpansBytesPercentage = "ingested_spans_bytes_percentage"
        case siem12MoRetentionUsage = "siem_12mo_retention_usage"
        case siem12MoRetentionPercentage = "siem_12mo_retention_percentage"
        case siem6MoRetentionUsage = "siem_6mo_retention_usage"
        case siem6MoRetentionPercentage = "siem_6mo_retention_percentage"
        case siemAnalyzedLogsAddOnUsage = "siem_analyzed_logs_add_on_usage"
        case siemAnalyzedLogsAddOnPercentage = "siem_analyzed_logs_add_on_percentage"
        case siemIngestedBytesUsage = "siem_ingested_bytes_usage"
        case siemIngestedBytesPercentage = "siem_ingested_bytes_percentage"
        case workflowExecutionsUsage = "workflow_executions_usage"
        case workflowExecutionsPercentage = "workflow_executions_percentage"
        case scaFargateUsage = "sca_fargate_usage"
        case scaFargatePercentage = "sca_fargate_percentage"
        case empty = "*"
    }
}
