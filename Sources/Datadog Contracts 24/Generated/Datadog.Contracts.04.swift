public import Coder
public import Datadog_Types
public import Datadog_Types_17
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
    public struct HourlyAttribution: HourlyAttribution.Interface, Sendable {
        public protocol Interface {
            func get(_ query: DatadogContracts24.V1.Usage.HourlyAttribution.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.HourlyUsageAttributionResponse
        }
    }
}

extension DatadogContracts24.V1.Usage.HourlyAttribution: HTTP.Interface {}

extension DatadogContracts24.V1.Usage.HourlyAttribution.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/usage/hourly-attribution"
        HTTP.Query.form(DatadogContracts24.V1.Usage.HourlyAttribution.Request.GetQuery.self)
    }
}

extension DatadogContracts24.V1.Usage.HourlyAttribution {
    public enum Request {}
}

extension DatadogContracts24.V1.Usage.HourlyAttribution.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var startHr: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var usageType: DatadogContracts24.V1.Usage.HourlyAttribution.Request.GetQuery.UsageType
        public var endHr: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var nextRecordId: String?
        public var tagBreakdownKeys: String?
        public var includeDescendants: Bool?

        public init(
            startHr: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            usageType: DatadogContracts24.V1.Usage.HourlyAttribution.Request.GetQuery.UsageType,
            endHr: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            nextRecordId: String? = nil,
            tagBreakdownKeys: String? = nil,
            includeDescendants: Bool? = nil
        ) {
            self.startHr = startHr
            self.usageType = usageType
            self.endHr = endHr
            self.nextRecordId = nextRecordId
            self.tagBreakdownKeys = tagBreakdownKeys
            self.includeDescendants = includeDescendants
        }
    }
}

extension DatadogContracts24.V1.Usage.HourlyAttribution.Request.GetQuery.UsageType {
    public var description: String { rawValue }
}

extension DatadogContracts24.V1.Usage.HourlyAttribution.Request.GetQuery {
    public enum UsageType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case apiUsage = "api_usage"
        case apmFargateUsage = "apm_fargate_usage"
        case apmHostUsage = "apm_host_usage"
        case apmUsmUsage = "apm_usm_usage"
        case appsecFargateUsage = "appsec_fargate_usage"
        case appsecUsage = "appsec_usage"
        case asmServerlessTracedInvocationsUsage = "asm_serverless_traced_invocations_usage"
        case asmServerlessTracedInvocationsPercentage = "asm_serverless_traced_invocations_percentage"
        case bitsAiInvestigationsUsage = "bits_ai_investigations_usage"
        case browserUsage = "browser_usage"
        case ciCodeCoverageCommittersPercentage = "ci_code_coverage_committers_percentage"
        case ciCodeCoverageCommittersUsage = "ci_code_coverage_committers_usage"
        case ciPipelineIndexedSpansUsage = "ci_pipeline_indexed_spans_usage"
        case ciTestIndexedSpansUsage = "ci_test_indexed_spans_usage"
        case ciVisibilityItrUsage = "ci_visibility_itr_usage"
        case cloudSiemUsage = "cloud_siem_usage"
        case codeSecurityHostUsage = "code_security_host_usage"
        case containerExclAgentUsage = "container_excl_agent_usage"
        case containerUsage = "container_usage"
        case cspmContainersUsage = "cspm_containers_usage"
        case cspmHostsUsage = "cspm_hosts_usage"
        case customEventUsage = "custom_event_usage"
        case customIngestedTimeseriesUsage = "custom_ingested_timeseries_usage"
        case customTimeseriesUsage = "custom_timeseries_usage"
        case cwsContainersUsage = "cws_containers_usage"
        case cwsFargateTaskUsage = "cws_fargate_task_usage"
        case cwsHostsUsage = "cws_hosts_usage"
        case dataJobsMonitoringUsage = "data_jobs_monitoring_usage"
        case dataStreamMonitoringUsage = "data_stream_monitoring_usage"
        case dbmHostsUsage = "dbm_hosts_usage"
        case dbmQueriesUsage = "dbm_queries_usage"
        case errorTrackingUsage = "error_tracking_usage"
        case errorTrackingPercentage = "error_tracking_percentage"
        case estimatedIndexedSpansUsage = "estimated_indexed_spans_usage"
        case estimatedIngestedSpansUsage = "estimated_ingested_spans_usage"
        case fargateUsage = "fargate_usage"
        case flexLogsStarter = "flex_logs_starter"
        case flexStoredLogs = "flex_stored_logs"
        case functionsUsage = "functions_usage"
        case incidentManagementMonthlyActiveUsersUsage = "incident_management_monthly_active_users_usage"
        case indexedSpansUsage = "indexed_spans_usage"
        case infraHostUsage = "infra_host_usage"
        case infraHostBasicUsage = "infra_host_basic_usage"
        case ingestedLogsBytesUsage = "ingested_logs_bytes_usage"
        case ingestedSpansBytesUsage = "ingested_spans_bytes_usage"
        case invocationsUsage = "invocations_usage"
        case lambdaTracedInvocationsUsage = "lambda_traced_invocations_usage"
        case llmObservabilityUsage = "llm_observability_usage"
        case llmSpansUsage = "llm_spans_usage"
        case logsIndexed15DayUsage = "logs_indexed_15day_usage"
        case logsIndexed180DayUsage = "logs_indexed_180day_usage"
        case logsIndexed1DayUsage = "logs_indexed_1day_usage"
        case logsIndexed30DayUsage = "logs_indexed_30day_usage"
        case logsIndexed360DayUsage = "logs_indexed_360day_usage"
        case logsIndexed3DayUsage = "logs_indexed_3day_usage"
        case logsIndexed45DayUsage = "logs_indexed_45day_usage"
        case logsIndexed60DayUsage = "logs_indexed_60day_usage"
        case logsIndexed7DayUsage = "logs_indexed_7day_usage"
        case logsIndexed90DayUsage = "logs_indexed_90day_usage"
        case logsIndexedCustomRetentionUsage = "logs_indexed_custom_retention_usage"
        case mobileAppTestingUsage = "mobile_app_testing_usage"
        case ndmNetflowUsage = "ndm_netflow_usage"
        case npmHostUsage = "npm_host_usage"
        case networkDeviceWirelessUsage = "network_device_wireless_usage"
        case obsPipelineBytesUsage = "obs_pipeline_bytes_usage"
        case obsPipelinesVcpuUsage = "obs_pipelines_vcpu_usage"
        case onlineArchiveUsage = "online_archive_usage"
        case productAnalyticsSessionUsage = "product_analytics_session_usage"
        case profiledContainerUsage = "profiled_container_usage"
        case profiledFargateUsage = "profiled_fargate_usage"
        case profiledHostUsage = "profiled_host_usage"
        case publishedApp = "published_app"
        case rumBrowserMobileSessionsUsage = "rum_browser_mobile_sessions_usage"
        case rumIngestedUsage = "rum_ingested_usage"
        case rumInvestigateUsage = "rum_investigate_usage"
        case rumReplaySessionsUsage = "rum_replay_sessions_usage"
        case rumSessionReplayAddOnUsage = "rum_session_replay_add_on_usage"
        case scaFargateUsage = "sca_fargate_usage"
        case sdsScannedBytesUsage = "sds_scanned_bytes_usage"
        case serverlessAppsUsage = "serverless_apps_usage"
        case serverlessAppsApmUsage = "serverless_apps_apm_usage"
        case siem12MoRetentionUsage = "siem_12mo_retention_usage"
        case siem6MoRetentionUsage = "siem_6mo_retention_usage"
        case siemAnalyzedLogsAddOnUsage = "siem_analyzed_logs_add_on_usage"
        case siemIngestedBytesUsage = "siem_ingested_bytes_usage"
        case snmpUsage = "snmp_usage"
        case universalServiceMonitoringUsage = "universal_service_monitoring_usage"
        case vulnManagementHostsUsage = "vuln_management_hosts_usage"
        case workflowExecutionsUsage = "workflow_executions_usage"
    }
}
