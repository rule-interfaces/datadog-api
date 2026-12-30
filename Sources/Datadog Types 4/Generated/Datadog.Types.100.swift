public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HourlyUsageAttributionBody: Hashable, Sendable, JSON.Coded {
        public var hour: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var orgName: String?
        public var publicId: String?
        public var region: String?
        public var tagConfigSource: String?
        public var tags: [String: [String]]?
        public var totalUsageSum: Double?
        public var updatedAt: String?
        public var usageType: Datadog.HourlyUsageAttributionBody.UsageType?

        public init(
            hour: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            orgName: String? = nil,
            publicId: String? = nil,
            region: String? = nil,
            tagConfigSource: String? = nil,
            tags: [String: [String]]? = nil,
            totalUsageSum: Double? = nil,
            updatedAt: String? = nil,
            usageType: Datadog.HourlyUsageAttributionBody.UsageType? = nil
        ) {
            self.hour = hour
            self.orgName = orgName
            self.publicId = publicId
            self.region = region
            self.tagConfigSource = tagConfigSource
            self.tags = tags
            self.totalUsageSum = totalUsageSum
            self.updatedAt = updatedAt
            self.usageType = usageType
        }
    }
}

extension Datadog.HourlyUsageAttributionBody.UsageType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api_usage": .apiUsage
            case "apm_fargate_usage": .apmFargateUsage
            case "apm_host_usage": .apmHostUsage
            case "apm_usm_usage": .apmUsmUsage
            case "appsec_fargate_usage": .appsecFargateUsage
            case "appsec_usage": .appsecUsage
            case "asm_serverless_traced_invocations_usage": .asmServerlessTracedInvocationsUsage
            case "asm_serverless_traced_invocations_percentage": .asmServerlessTracedInvocationsPercentage
            case "bits_ai_investigations_usage": .bitsAiInvestigationsUsage
            case "browser_usage": .browserUsage
            case "ci_code_coverage_committers_percentage": .ciCodeCoverageCommittersPercentage
            case "ci_code_coverage_committers_usage": .ciCodeCoverageCommittersUsage
            case "ci_pipeline_indexed_spans_usage": .ciPipelineIndexedSpansUsage
            case "ci_test_indexed_spans_usage": .ciTestIndexedSpansUsage
            case "ci_visibility_itr_usage": .ciVisibilityItrUsage
            case "cloud_siem_usage": .cloudSiemUsage
            case "code_security_host_usage": .codeSecurityHostUsage
            case "container_excl_agent_usage": .containerExclAgentUsage
            case "container_usage": .containerUsage
            case "cspm_containers_usage": .cspmContainersUsage
            case "cspm_hosts_usage": .cspmHostsUsage
            case "custom_event_usage": .customEventUsage
            case "custom_ingested_timeseries_usage": .customIngestedTimeseriesUsage
            case "custom_timeseries_usage": .customTimeseriesUsage
            case "cws_containers_usage": .cwsContainersUsage
            case "cws_fargate_task_usage": .cwsFargateTaskUsage
            case "cws_hosts_usage": .cwsHostsUsage
            case "data_jobs_monitoring_usage": .dataJobsMonitoringUsage
            case "data_stream_monitoring_usage": .dataStreamMonitoringUsage
            case "dbm_hosts_usage": .dbmHostsUsage
            case "dbm_queries_usage": .dbmQueriesUsage
            case "error_tracking_usage": .errorTrackingUsage
            case "error_tracking_percentage": .errorTrackingPercentage
            case "estimated_indexed_spans_usage": .estimatedIndexedSpansUsage
            case "estimated_ingested_spans_usage": .estimatedIngestedSpansUsage
            case "fargate_usage": .fargateUsage
            case "flex_logs_starter": .flexLogsStarter
            case "flex_stored_logs": .flexStoredLogs
            case "functions_usage": .functionsUsage
            case "incident_management_monthly_active_users_usage": .incidentManagementMonthlyActiveUsersUsage
            case "indexed_spans_usage": .indexedSpansUsage
            case "infra_host_usage": .infraHostUsage
            case "infra_host_basic_usage": .infraHostBasicUsage
            case "ingested_logs_bytes_usage": .ingestedLogsBytesUsage
            case "ingested_spans_bytes_usage": .ingestedSpansBytesUsage
            case "invocations_usage": .invocationsUsage
            case "lambda_traced_invocations_usage": .lambdaTracedInvocationsUsage
            case "llm_observability_usage": .llmObservabilityUsage
            case "llm_spans_usage": .llmSpansUsage
            case "logs_indexed_15day_usage": .logsIndexed15DayUsage
            case "logs_indexed_180day_usage": .logsIndexed180DayUsage
            case "logs_indexed_1day_usage": .logsIndexed1DayUsage
            case "logs_indexed_30day_usage": .logsIndexed30DayUsage
            case "logs_indexed_360day_usage": .logsIndexed360DayUsage
            case "logs_indexed_3day_usage": .logsIndexed3DayUsage
            case "logs_indexed_45day_usage": .logsIndexed45DayUsage
            case "logs_indexed_60day_usage": .logsIndexed60DayUsage
            case "logs_indexed_7day_usage": .logsIndexed7DayUsage
            case "logs_indexed_90day_usage": .logsIndexed90DayUsage
            case "logs_indexed_custom_retention_usage": .logsIndexedCustomRetentionUsage
            case "mobile_app_testing_usage": .mobileAppTestingUsage
            case "ndm_netflow_usage": .ndmNetflowUsage
            case "npm_host_usage": .npmHostUsage
            case "network_device_wireless_usage": .networkDeviceWirelessUsage
            case "obs_pipeline_bytes_usage": .obsPipelineBytesUsage
            case "obs_pipelines_vcpu_usage": .obsPipelinesVcpuUsage
            case "online_archive_usage": .onlineArchiveUsage
            case "product_analytics_session_usage": .productAnalyticsSessionUsage
            case "profiled_container_usage": .profiledContainerUsage
            case "profiled_fargate_usage": .profiledFargateUsage
            case "profiled_host_usage": .profiledHostUsage
            case "published_app": .publishedApp
            case "rum_browser_mobile_sessions_usage": .rumBrowserMobileSessionsUsage
            case "rum_ingested_usage": .rumIngestedUsage
            case "rum_investigate_usage": .rumInvestigateUsage
            case "rum_replay_sessions_usage": .rumReplaySessionsUsage
            case "rum_session_replay_add_on_usage": .rumSessionReplayAddOnUsage
            case "sca_fargate_usage": .scaFargateUsage
            case "sds_scanned_bytes_usage": .sdsScannedBytesUsage
            case "serverless_apps_usage": .serverlessAppsUsage
            case "serverless_apps_apm_usage": .serverlessAppsApmUsage
            case "siem_12mo_retention_usage": .siem12MoRetentionUsage
            case "siem_6mo_retention_usage": .siem6MoRetentionUsage
            case "siem_analyzed_logs_add_on_usage": .siemAnalyzedLogsAddOnUsage
            case "siem_ingested_bytes_usage": .siemIngestedBytesUsage
            case "snmp_usage": .snmpUsage
            case "universal_service_monitoring_usage": .universalServiceMonitoringUsage
            case "vuln_management_hosts_usage": .vulnManagementHostsUsage
            case "workflow_executions_usage": .workflowExecutionsUsage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apiUsage: "api_usage"
        case .apmFargateUsage: "apm_fargate_usage"
        case .apmHostUsage: "apm_host_usage"
        case .apmUsmUsage: "apm_usm_usage"
        case .appsecFargateUsage: "appsec_fargate_usage"
        case .appsecUsage: "appsec_usage"
        case .asmServerlessTracedInvocationsUsage: "asm_serverless_traced_invocations_usage"
        case .asmServerlessTracedInvocationsPercentage: "asm_serverless_traced_invocations_percentage"
        case .bitsAiInvestigationsUsage: "bits_ai_investigations_usage"
        case .browserUsage: "browser_usage"
        case .ciCodeCoverageCommittersPercentage: "ci_code_coverage_committers_percentage"
        case .ciCodeCoverageCommittersUsage: "ci_code_coverage_committers_usage"
        case .ciPipelineIndexedSpansUsage: "ci_pipeline_indexed_spans_usage"
        case .ciTestIndexedSpansUsage: "ci_test_indexed_spans_usage"
        case .ciVisibilityItrUsage: "ci_visibility_itr_usage"
        case .cloudSiemUsage: "cloud_siem_usage"
        case .codeSecurityHostUsage: "code_security_host_usage"
        case .containerExclAgentUsage: "container_excl_agent_usage"
        case .containerUsage: "container_usage"
        case .cspmContainersUsage: "cspm_containers_usage"
        case .cspmHostsUsage: "cspm_hosts_usage"
        case .customEventUsage: "custom_event_usage"
        case .customIngestedTimeseriesUsage: "custom_ingested_timeseries_usage"
        case .customTimeseriesUsage: "custom_timeseries_usage"
        case .cwsContainersUsage: "cws_containers_usage"
        case .cwsFargateTaskUsage: "cws_fargate_task_usage"
        case .cwsHostsUsage: "cws_hosts_usage"
        case .dataJobsMonitoringUsage: "data_jobs_monitoring_usage"
        case .dataStreamMonitoringUsage: "data_stream_monitoring_usage"
        case .dbmHostsUsage: "dbm_hosts_usage"
        case .dbmQueriesUsage: "dbm_queries_usage"
        case .errorTrackingUsage: "error_tracking_usage"
        case .errorTrackingPercentage: "error_tracking_percentage"
        case .estimatedIndexedSpansUsage: "estimated_indexed_spans_usage"
        case .estimatedIngestedSpansUsage: "estimated_ingested_spans_usage"
        case .fargateUsage: "fargate_usage"
        case .flexLogsStarter: "flex_logs_starter"
        case .flexStoredLogs: "flex_stored_logs"
        case .functionsUsage: "functions_usage"
        case .incidentManagementMonthlyActiveUsersUsage: "incident_management_monthly_active_users_usage"
        case .indexedSpansUsage: "indexed_spans_usage"
        case .infraHostUsage: "infra_host_usage"
        case .infraHostBasicUsage: "infra_host_basic_usage"
        case .ingestedLogsBytesUsage: "ingested_logs_bytes_usage"
        case .ingestedSpansBytesUsage: "ingested_spans_bytes_usage"
        case .invocationsUsage: "invocations_usage"
        case .lambdaTracedInvocationsUsage: "lambda_traced_invocations_usage"
        case .llmObservabilityUsage: "llm_observability_usage"
        case .llmSpansUsage: "llm_spans_usage"
        case .logsIndexed15DayUsage: "logs_indexed_15day_usage"
        case .logsIndexed180DayUsage: "logs_indexed_180day_usage"
        case .logsIndexed1DayUsage: "logs_indexed_1day_usage"
        case .logsIndexed30DayUsage: "logs_indexed_30day_usage"
        case .logsIndexed360DayUsage: "logs_indexed_360day_usage"
        case .logsIndexed3DayUsage: "logs_indexed_3day_usage"
        case .logsIndexed45DayUsage: "logs_indexed_45day_usage"
        case .logsIndexed60DayUsage: "logs_indexed_60day_usage"
        case .logsIndexed7DayUsage: "logs_indexed_7day_usage"
        case .logsIndexed90DayUsage: "logs_indexed_90day_usage"
        case .logsIndexedCustomRetentionUsage: "logs_indexed_custom_retention_usage"
        case .mobileAppTestingUsage: "mobile_app_testing_usage"
        case .ndmNetflowUsage: "ndm_netflow_usage"
        case .npmHostUsage: "npm_host_usage"
        case .networkDeviceWirelessUsage: "network_device_wireless_usage"
        case .obsPipelineBytesUsage: "obs_pipeline_bytes_usage"
        case .obsPipelinesVcpuUsage: "obs_pipelines_vcpu_usage"
        case .onlineArchiveUsage: "online_archive_usage"
        case .productAnalyticsSessionUsage: "product_analytics_session_usage"
        case .profiledContainerUsage: "profiled_container_usage"
        case .profiledFargateUsage: "profiled_fargate_usage"
        case .profiledHostUsage: "profiled_host_usage"
        case .publishedApp: "published_app"
        case .rumBrowserMobileSessionsUsage: "rum_browser_mobile_sessions_usage"
        case .rumIngestedUsage: "rum_ingested_usage"
        case .rumInvestigateUsage: "rum_investigate_usage"
        case .rumReplaySessionsUsage: "rum_replay_sessions_usage"
        case .rumSessionReplayAddOnUsage: "rum_session_replay_add_on_usage"
        case .scaFargateUsage: "sca_fargate_usage"
        case .sdsScannedBytesUsage: "sds_scanned_bytes_usage"
        case .serverlessAppsUsage: "serverless_apps_usage"
        case .serverlessAppsApmUsage: "serverless_apps_apm_usage"
        case .siem12MoRetentionUsage: "siem_12mo_retention_usage"
        case .siem6MoRetentionUsage: "siem_6mo_retention_usage"
        case .siemAnalyzedLogsAddOnUsage: "siem_analyzed_logs_add_on_usage"
        case .siemIngestedBytesUsage: "siem_ingested_bytes_usage"
        case .snmpUsage: "snmp_usage"
        case .universalServiceMonitoringUsage: "universal_service_monitoring_usage"
        case .vulnManagementHostsUsage: "vuln_management_hosts_usage"
        case .workflowExecutionsUsage: "workflow_executions_usage"
        case .other(let value): value
        }
    }
}

extension Datadog.HourlyUsageAttributionBody {
    public enum UsageType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apiUsage
        case apmFargateUsage
        case apmHostUsage
        case apmUsmUsage
        case appsecFargateUsage
        case appsecUsage
        case asmServerlessTracedInvocationsUsage
        case asmServerlessTracedInvocationsPercentage
        case bitsAiInvestigationsUsage
        case browserUsage
        case ciCodeCoverageCommittersPercentage
        case ciCodeCoverageCommittersUsage
        case ciPipelineIndexedSpansUsage
        case ciTestIndexedSpansUsage
        case ciVisibilityItrUsage
        case cloudSiemUsage
        case codeSecurityHostUsage
        case containerExclAgentUsage
        case containerUsage
        case cspmContainersUsage
        case cspmHostsUsage
        case customEventUsage
        case customIngestedTimeseriesUsage
        case customTimeseriesUsage
        case cwsContainersUsage
        case cwsFargateTaskUsage
        case cwsHostsUsage
        case dataJobsMonitoringUsage
        case dataStreamMonitoringUsage
        case dbmHostsUsage
        case dbmQueriesUsage
        case errorTrackingUsage
        case errorTrackingPercentage
        case estimatedIndexedSpansUsage
        case estimatedIngestedSpansUsage
        case fargateUsage
        case flexLogsStarter
        case flexStoredLogs
        case functionsUsage
        case incidentManagementMonthlyActiveUsersUsage
        case indexedSpansUsage
        case infraHostUsage
        case infraHostBasicUsage
        case ingestedLogsBytesUsage
        case ingestedSpansBytesUsage
        case invocationsUsage
        case lambdaTracedInvocationsUsage
        case llmObservabilityUsage
        case llmSpansUsage
        case logsIndexed15DayUsage
        case logsIndexed180DayUsage
        case logsIndexed1DayUsage
        case logsIndexed30DayUsage
        case logsIndexed360DayUsage
        case logsIndexed3DayUsage
        case logsIndexed45DayUsage
        case logsIndexed60DayUsage
        case logsIndexed7DayUsage
        case logsIndexed90DayUsage
        case logsIndexedCustomRetentionUsage
        case mobileAppTestingUsage
        case ndmNetflowUsage
        case npmHostUsage
        case networkDeviceWirelessUsage
        case obsPipelineBytesUsage
        case obsPipelinesVcpuUsage
        case onlineArchiveUsage
        case productAnalyticsSessionUsage
        case profiledContainerUsage
        case profiledFargateUsage
        case profiledHostUsage
        case publishedApp
        case rumBrowserMobileSessionsUsage
        case rumIngestedUsage
        case rumInvestigateUsage
        case rumReplaySessionsUsage
        case rumSessionReplayAddOnUsage
        case scaFargateUsage
        case sdsScannedBytesUsage
        case serverlessAppsUsage
        case serverlessAppsApmUsage
        case siem12MoRetentionUsage
        case siem6MoRetentionUsage
        case siemAnalyzedLogsAddOnUsage
        case siemIngestedBytesUsage
        case snmpUsage
        case universalServiceMonitoringUsage
        case vulnManagementHostsUsage
        case workflowExecutionsUsage
        case other(String)
    }
}
