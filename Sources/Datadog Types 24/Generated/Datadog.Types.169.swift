public import Coder
import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_21
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageSummaryResponse: Hashable, Sendable, JSON.Coded {
        public var agentHostTop99pSum: Int64?
        public var aiCreditsAgentBuilderAiCreditsAggSum: Int64?
        public var aiCreditsAggSum: Int64?
        public var aiCreditsBitsAssistantAiCreditsAggSum: Int64?
        public var aiCreditsBitsDevAiCreditsAggSum: Int64?
        public var aiCreditsBitsSreAiCreditsAggSum: Int64?
        public var apmAzureAppServiceHostTop99pSum: Int64?
        public var apmDevsecopsHostTop99pSum: Int64?
        public var apmEnterpriseStandaloneHostsTop99pSum: Int64?
        public var apmFargateCountAvgSum: Int64?
        public var apmHostTop99pSum: Int64?
        public var apmProStandaloneHostsTop99pSum: Int64?
        public var appsecFargateCountAvgSum: Int64?
        public var asmServerlessAggSum: Int64?
        public var auditLogsLinesIndexedAggSum: Int64?
        public var auditTrailEnabledHwmSum: Int64?
        public var auditTrailEventForwardingEventsAggSum: Int64?
        public var avgProfiledFargateTasksSum: Int64?
        public var awsHostTop99pSum: Int64?
        public var awsLambdaFuncCount: Int64?
        public var awsLambdaInvocationsSum: Int64?
        public var azureAppServiceTop99pSum: Int64?
        public var azureHostTop99pSum: Int64?
        public var billableIngestedBytesAggSum: Int64?
        public var bitsAiInvestigationsAggSum: Int64?
        public var browserRumLiteSessionCountAggSum: Int64?
        public var browserRumReplaySessionCountAggSum: Int64?
        public var browserRumUnitsAggSum: Int64?
        public var ccmAnthropicSpendLastSum: Int64?
        public var ccmAwsSpendLastSum: Int64?
        public var ccmAzureSpendLastSum: Int64?
        public var ccmConfluentSpendLastSum: Int64?
        public var ccmDatabricksSpendLastSum: Int64?
        public var ccmElasticSpendLastSum: Int64?
        public var ccmFastlySpendLastSum: Int64?
        public var ccmGcpSpendLastSum: Int64?
        public var ccmGithubSpendLastSum: Int64?
        public var ccmMongodbSpendLastSum: Int64?
        public var ccmOciSpendLastSum: Int64?
        public var ccmOpenaiSpendLastSum: Int64?
        public var ccmSnowflakeSpendLastSum: Int64?
        public var ccmSpendMonitoredEntLastSum: Int64?
        public var ccmSpendMonitoredProLastSum: Int64?
        public var ccmTwilioSpendLastSum: Int64?
        public var ciPipelineIndexedSpansAggSum: Int64?
        public var ciTestIndexedSpansAggSum: Int64?
        public var ciVisibilityItrCommittersHwmSum: Int64?
        public var ciVisibilityPipelineCommittersHwmSum: Int64?
        public var ciVisibilityTestCommittersHwmSum: Int64?
        public var cloudCostManagementAwsHostCountAvgSum: Int64?
        public var cloudCostManagementAzureHostCountAvgSum: Int64?
        public var cloudCostManagementGcpHostCountAvgSum: Int64?
        public var cloudCostManagementHostCountAvgSum: Int64?
        public var cloudCostManagementOciHostCountAvgSum: Int64?
        public var cloudSiemEventsAggSum: Int64?
        public var cloudSiemIndexedLogsAggSum: Int64?
        public var codeAnalysisSaCommittersHwmSum: Int64?
        public var codeAnalysisScaCommittersHwmSum: Int64?
        public var codeSecurityHostTop99pSum: Int64?
        public var containerAvgSum: Int64?
        public var containerExclAgentAvgSum: Int64?
        public var containerHwmSum: Int64?
        public var csmContainerEnterpriseComplianceCountAggSum: Int64?
        public var csmContainerEnterpriseCwsCountAggSum: Int64?
        public var csmContainerEnterpriseTotalCountAggSum: Int64?
        public var csmHostEnterpriseAasHostCountTop99pSum: Int64?
        public var csmHostEnterpriseAwsHostCountTop99pSum: Int64?
        public var csmHostEnterpriseAzureHostCountTop99pSum: Int64?
        public var csmHostEnterpriseComplianceHostCountTop99pSum: Int64?
        public var csmHostEnterpriseCwsHostCountTop99pSum: Int64?
        public var csmHostEnterpriseGcpHostCountTop99pSum: Int64?
        public var csmHostEnterpriseOciHostCountTop99pSum: Int64?
        public var csmHostEnterpriseTotalHostCountTop99pSum: Int64?
        public var csmHostProHostsAgentlessScannersAggSum: Int64?
        public var csmHostProHostsAgentlessScannersTop99pSum: Int64?
        public var csmHostProOciHostCountTop99pSum: Int64?
        public var cspmAasHostTop99pSum: Int64?
        public var cspmAwsHostTop99pSum: Int64?
        public var cspmAzureHostTop99pSum: Int64?
        public var cspmContainerAvgSum: Int64?
        public var cspmContainerHwmSum: Int64?
        public var cspmGcpHostTop99pSum: Int64?
        public var cspmHostTop99pSum: Int64?
        public var cspmHostsAgentlessScannersAggSum: Int64?
        public var cspmHostsAgentlessScannersTop99pSum: Int64?
        public var customHistoricalTsSum: Int64?
        public var customLiveTsSum: Int64?
        public var customTsSum: Int64?
        public var cwsContainerAvgSum: Int64?
        public var cwsFargateTaskAvgSum: Int64?
        public var cwsHostTop99pSum: Int64?
        public var dataJobsMonitoringHostHrAggSum: Int64?
        public var dataStreamMonitoringHostCountAggSum: Int64?
        public var dataStreamMonitoringHostCountTop99pSum: Int64?
        public var dbmHostTop99pSum: Int64?
        public var dbmQueriesAvgSum: Int64?
        public var doJobsMonitoringOrchestratorsJobHoursAggSum: Int64?
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ephInfraHostAgentAggSum: Int64?
        public var ephInfraHostAlibabaAggSum: Int64?
        public var ephInfraHostAwsAggSum: Int64?
        public var ephInfraHostAzureAggSum: Int64?
        public var ephInfraHostBasicAggSum: Int64?
        public var ephInfraHostBasicInfraBasicAgentAggSum: Int64?
        public var ephInfraHostBasicInfraBasicVsphereAggSum: Int64?
        public var ephInfraHostEntAggSum: Int64?
        public var ephInfraHostGcpAggSum: Int64?
        public var ephInfraHostHerokuAggSum: Int64?
        public var ephInfraHostOnlyAasAggSum: Int64?
        public var ephInfraHostOnlyVsphereAggSum: Int64?
        public var ephInfraHostOpentelemetryAggSum: Int64?
        public var ephInfraHostOpentelemetryApmAggSum: Int64?
        public var ephInfraHostProAggSum: Int64?
        public var ephInfraHostProplusAggSum: Int64?
        public var ephInfraHostProxmoxAggSum: Int64?
        public var errorTrackingApmErrorEventsAggSum: Int64?
        public var errorTrackingErrorEventsAggSum: Int64?
        public var errorTrackingEventsAggSum: Int64?
        public var errorTrackingRumErrorEventsAggSum: Int64?
        public var eventManagementCorrelationAggSum: Int64?
        public var eventManagementCorrelationCorrelatedEventsAggSum: Int64?
        public var eventManagementCorrelationCorrelatedRelatedEventsAggSum: Int64?
        public var fargateContainerProfilerProfilingFargateAvgSum: Int64?
        public var fargateContainerProfilerProfilingFargateEksAvgSum: Int64?
        public var fargateTasksCountAvgSum: Int64?
        public var fargateTasksCountHwmSum: Int64?
        public var featureFlagsConfigRequestsAggSum: Int64?
        public var flexLogsComputeLargeAvgSum: Int64?
        public var flexLogsComputeMediumAvgSum: Int64?
        public var flexLogsComputeSmallAvgSum: Int64?
        public var flexLogsComputeXlargeAvgSum: Int64?
        public var flexLogsComputeXsmallAvgSum: Int64?
        public var flexLogsStarterAvgSum: Int64?
        public var flexLogsStarterStorageIndexAvgSum: Int64?
        public var flexLogsStarterStorageRetentionAdjustmentAvgSum: Int64?
        public var flexStoredLogsAvgSum: Int64?
        public var forwardingEventsBytesAggSum: Int64?
        public var gcpHostTop99pSum: Int64?
        public var herokuHostTop99pSum: Int64?
        public var incidentManagementMonthlyActiveUsersHwmSum: Int64?
        public var incidentManagementSeatsHwmSum: Int64?
        public var indexedEventsCountAggSum: Int64?
        public var indexedPointsAggSum: Int64?
        public var infraCpuAggSum: Int64?
        public var infraCpuAvgSum: Int64?
        public var infraCpuDefaultInfraHostVcpuAgentAggSum: Int64?
        public var infraCpuDefaultInfraHostVcpuAgentAvgSum: Int64?
        public var infraCpuDefaultInfraHostVcpuAgentBasicAggSum: Int64?
        public var infraCpuDefaultInfraHostVcpuAgentBasicAvgSum: Int64?
        public var infraCpuDefaultInfraHostVcpuAwsAggSum: Int64?
        public var infraCpuDefaultInfraHostVcpuAwsAvgSum: Int64?
        public var infraCpuDefaultInfraHostVcpuAzureAggSum: Int64?
        public var infraCpuDefaultInfraHostVcpuAzureAvgSum: Int64?
        public var infraCpuDefaultInfraHostVcpuGcpAggSum: Int64?
        public var infraCpuDefaultInfraHostVcpuGcpAvgSum: Int64?
        public var infraCpuDefaultInfraHostVcpuNutanixAggSum: Int64?
        public var infraCpuDefaultInfraHostVcpuNutanixAvgSum: Int64?
        public var infraCpuDefaultInfraHostVcpuNutanixBasicAggSum: Int64?
        public var infraCpuDefaultInfraHostVcpuNutanixBasicAvgSum: Int64?
        public var infraCpuDefaultInfraHostVcpuOpentelemetryAggSum: Int64?
        public var infraCpuDefaultInfraHostVcpuOpentelemetryAvgSum: Int64?
        public var infraCpuObservedInfraHostVcpuAgentAggSum: Int64?
        public var infraCpuObservedInfraHostVcpuAgentAvgSum: Int64?
        public var infraCpuObservedInfraHostVcpuAwsAggSum: Int64?
        public var infraCpuObservedInfraHostVcpuAwsAvgSum: Int64?
        public var infraCpuObservedInfraHostVcpuAzureAggSum: Int64?
        public var infraCpuObservedInfraHostVcpuAzureAvgSum: Int64?
        public var infraCpuObservedInfraHostVcpuGcpAggSum: Int64?
        public var infraCpuObservedInfraHostVcpuGcpAvgSum: Int64?
        public var infraCpuObservedInfraHostVcpuNutanixAggSum: Int64?
        public var infraCpuObservedInfraHostVcpuNutanixAvgSum: Int64?
        public var infraCpuObservedInfraHostVcpuOpentelemetryAggSum: Int64?
        public var infraCpuObservedInfraHostVcpuOpentelemetryAvgSum: Int64?
        public var infraEdgeMonitoringDevicesTop99pSum: Int64?
        public var infraHostBasicInfraBasicAgentTop99pSum: Int64?
        public var infraHostBasicInfraBasicVsphereTop99pSum: Int64?
        public var infraHostBasicTop99pSum: Int64?
        public var infraHostTop99pSum: Int64?
        public var infraStorageMgmtObjectsCountAvgSum: Int64?
        public var ingestPointsAggSum: Int64?
        public var ingestedEventsBytesAggSum: Int64?
        public var iotApmHostAggSum: Int64?
        public var iotApmHostTop99pSum: Int64?
        public var iotDeviceAggSum: Int64?
        public var iotDeviceTop99pSum: Int64?
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var liveIndexedEventsAggSum: Int64?
        public var liveIngestedBytesAggSum: Int64?
        @Named("llm_observability_15day_retention_spans_agg_sum")
        public var llmObservability15DayRetentionSpansAggSum: Int64?
        @Named("llm_observability_30day_retention_spans_agg_sum")
        public var llmObservability30DayRetentionSpansAggSum: Int64?
        @Named("llm_observability_60day_retention_spans_agg_sum")
        public var llmObservability60DayRetentionSpansAggSum: Int64?
        @Named("llm_observability_90day_retention_spans_agg_sum")
        public var llmObservability90DayRetentionSpansAggSum: Int64?
        public var llmObservabilityAggSum: Int64?
        public var llmObservabilityMinSpendAggSum: Int64?
        public var logsArchiveSearchGbScannedAggSum: Int64?
        public var logsByRetention: Datadog.LogsByRetention?
        public var metricNamesAggSum: Int64?
        public var mobileRumLiteSessionCountAggSum: Int64?
        public var mobileRumSessionCountAggSum: Int64?
        public var mobileRumSessionCountAndroidAggSum: Int64?
        public var mobileRumSessionCountFlutterAggSum: Int64?
        public var mobileRumSessionCountIosAggSum: Int64?
        public var mobileRumSessionCountReactnativeAggSum: Int64?
        public var mobileRumSessionCountRokuAggSum: Int64?
        public var mobileRumUnitsAggSum: Int64?
        public var ndmNetflowEventsAggSum: Int64?
        public var netflowIndexedEventsCountAggSum: Int64?
        public var networkDeviceWirelessTop99pSum: Int64?
        public var networkPathAggSum: Int64?
        public var npmHostTop99pSum: Int64?
        public var observabilityPipelinesBytesProcessedAggSum: Int64?
        public var ociHostAggSum: Int64?
        public var ociHostTop99pSum: Int64?
        public var onCallSeatHwmSum: Int64?
        public var onlineArchiveEventsCountAggSum: Int64?
        public var opentelemetryApmHostTop99pSum: Int64?
        public var opentelemetryHostTop99pSum: Int64?
        public var productAnalyticsAggSum: Int64?
        public var profilingAasCountTop99pSum: Int64?
        public var profilingContainerAgentCountAvg: Int64?
        public var profilingHostCountTop99pSum: Int64?
        public var proxmoxHostAggSum: Int64?
        public var proxmoxHostTop99pSum: Int64?
        public var publishedAppHwmSum: Int64?
        public var rehydratedIndexedEventsAggSum: Int64?
        public var rehydratedIngestedBytesAggSum: Int64?
        public var rumBrowserAndMobileSessionCount: Int64?
        public var rumBrowserLegacySessionCountAggSum: Int64?
        public var rumBrowserLiteSessionCountAggSum: Int64?
        public var rumBrowserReplaySessionCountAggSum: Int64?
        public var rumIndexedSessionsAggSum: Int64?
        public var rumIngestedSessionsAggSum: Int64?
        public var rumLiteSessionCountAggSum: Int64?
        public var rumMobileLegacySessionCountAndroidAggSum: Int64?
        public var rumMobileLegacySessionCountFlutterAggSum: Int64?
        public var rumMobileLegacySessionCountIosAggSum: Int64?
        public var rumMobileLegacySessionCountReactnativeAggSum: Int64?
        public var rumMobileLegacySessionCountRokuAggSum: Int64?
        public var rumMobileLiteSessionCountAndroidAggSum: Int64?
        public var rumMobileLiteSessionCountFlutterAggSum: Int64?
        public var rumMobileLiteSessionCountIosAggSum: Int64?
        public var rumMobileLiteSessionCountKotlinmultiplatformAggSum: Int64?
        public var rumMobileLiteSessionCountReactnativeAggSum: Int64?
        public var rumMobileLiteSessionCountRokuAggSum: Int64?
        public var rumMobileLiteSessionCountUnityAggSum: Int64?
        public var rumMobileReplaySessionCountAndroidAggSum: Int64?
        public var rumMobileReplaySessionCountIosAggSum: Int64?
        public var rumMobileReplaySessionCountKotlinmultiplatformAggSum: Int64?
        public var rumMobileReplaySessionCountReactnativeAggSum: Int64?
        public var rumReplaySessionCountAggSum: Int64?
        public var rumSessionCountAggSum: Int64?
        public var rumSessionReplayAddOnAggSum: Int64?
        public var rumTotalSessionCountAggSum: Int64?
        public var rumUnitsAggSum: Int64?
        public var scaFargateCountAvgSum: Int64?
        public var scaFargateCountHwmSum: Int64?
        public var sdsApmScannedBytesSum: Int64?
        public var sdsEventsScannedBytesSum: Int64?
        public var sdsLogsScannedBytesSum: Int64?
        public var sdsRumScannedBytesSum: Int64?
        public var sdsTotalScannedBytesSum: Int64?
        public var serverlessAppsApmApmAzureAppserviceInstancesAvgSum: Int64?
        public var serverlessAppsApmApmAzureAzurefunctionInstancesAvgSum: Int64?
        public var serverlessAppsApmApmAzureContainerappInstancesAvgSum: Int64?
        public var serverlessAppsApmApmFargateEcsTasksAvgSum: Int64?
        public var serverlessAppsApmApmGcpCloudfunctionInstancesAvgSum: Int64?
        public var serverlessAppsApmApmGcpCloudrunInstancesAvgSum: Int64?
        public var serverlessAppsApmApmGcpGkeAutopilotPodsAvgSum: Int64?
        public var serverlessAppsApmAvgSum: Int64?
        public var serverlessAppsApmExclFargateApmAzureAppserviceInstancesAvgSum: Int64?
        public var serverlessAppsApmExclFargateApmAzureAzurefunctionInstancesAvgSum: Int64?
        public var serverlessAppsApmExclFargateApmAzureContainerappInstancesAvgSum: Int64?
        public var serverlessAppsApmExclFargateApmGcpCloudfunctionInstancesAvgSum: Int64?
        public var serverlessAppsApmExclFargateApmGcpCloudrunInstancesAvgSum: Int64?
        public var serverlessAppsApmExclFargateApmGcpGkeAutopilotPodsAvgSum: Int64?
        public var serverlessAppsApmExclFargateAvgSum: Int64?
        public var serverlessAppsAzureContainerAppInstancesAvgSum: Int64?
        public var serverlessAppsAzureCountAvgSum: Int64?
        public var serverlessAppsAzureFunctionAppInstancesAvgSum: Int64?
        public var serverlessAppsAzureWebAppInstancesAvgSum: Int64?
        public var serverlessAppsDsmFargateTasksAvgSum: Int64?
        public var serverlessAppsEcsAvgSum: Int64?
        public var serverlessAppsEksAvgSum: Int64?
        public var serverlessAppsExclFargateAvgSum: Int64?
        public var serverlessAppsExclFargateAzureContainerAppInstancesAvgSum: Int64?
        public var serverlessAppsExclFargateAzureFunctionAppInstancesAvgSum: Int64?
        public var serverlessAppsExclFargateAzureWebAppInstancesAvgSum: Int64?
        public var serverlessAppsExclFargateGoogleCloudFunctionsInstancesAvgSum: Int64?
        public var serverlessAppsExclFargateGoogleCloudRunInstancesAvgSum: Int64?
        public var serverlessAppsExclFargateInfraGcpGkeAutopilotPodsAvgSum: Int64?
        public var serverlessAppsGoogleCloudFunctionsInstancesAvgSum: Int64?
        public var serverlessAppsGoogleCloudRunInstancesAvgSum: Int64?
        public var serverlessAppsGoogleCountAvgSum: Int64?
        public var serverlessAppsInfraGcpGkeAutopilotPodsAvgSum: Int64?
        public var serverlessAppsTotalCountAvgSum: Int64?
        @Named("siem_12mo_retention_agg_sum")
        public var siem12MoRetentionAggSum: Int64?
        @Named("siem_6mo_retention_agg_sum")
        public var siem6MoRetentionAggSum: Int64?
        public var siemAnalyzedLogsAddOnCountAggSum: Int64?
        public var snmpDeviceCountAggSum: Int64?
        public var snmpDeviceCountTop99pSum: Int64?
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var syntheticsBrowserCheckCallsCountAggSum: Int64?
        public var syntheticsCheckCallsCountAggSum: Int64?
        public var syntheticsMobileTestRunsAggSum: Int64?
        public var syntheticsParallelTestingMaxSlotsHwmSum: Int64?
        public var traceSearchIndexedEventsCountAggSum: Int64?
        public var twolIngestedEventsBytesAggSum: Int64?
        public var universalServiceMonitoringHostTop99pSum: Int64?
        public var usage: [Datadog.UsageSummaryDate]?
        public var vsphereHostTop99pSum: Int64?
        public var vulnManagementHostCountTop99pSum: Int64?
        public var workflowExecutionsUsageAggSum: Int64?

        @inline(never)
        public init(
            agentHostTop99pSum: Int64? = nil,
            aiCreditsAgentBuilderAiCreditsAggSum: Int64? = nil,
            aiCreditsAggSum: Int64? = nil,
            aiCreditsBitsAssistantAiCreditsAggSum: Int64? = nil,
            aiCreditsBitsDevAiCreditsAggSum: Int64? = nil,
            aiCreditsBitsSreAiCreditsAggSum: Int64? = nil,
            apmAzureAppServiceHostTop99pSum: Int64? = nil,
            apmDevsecopsHostTop99pSum: Int64? = nil,
            apmEnterpriseStandaloneHostsTop99pSum: Int64? = nil,
            apmFargateCountAvgSum: Int64? = nil,
            apmHostTop99pSum: Int64? = nil,
            apmProStandaloneHostsTop99pSum: Int64? = nil,
            appsecFargateCountAvgSum: Int64? = nil,
            asmServerlessAggSum: Int64? = nil,
            auditLogsLinesIndexedAggSum: Int64? = nil,
            auditTrailEnabledHwmSum: Int64? = nil,
            auditTrailEventForwardingEventsAggSum: Int64? = nil,
            avgProfiledFargateTasksSum: Int64? = nil,
            awsHostTop99pSum: Int64? = nil,
            awsLambdaFuncCount: Int64? = nil,
            awsLambdaInvocationsSum: Int64? = nil,
            azureAppServiceTop99pSum: Int64? = nil,
            azureHostTop99pSum: Int64? = nil,
            billableIngestedBytesAggSum: Int64? = nil,
            bitsAiInvestigationsAggSum: Int64? = nil,
            browserRumLiteSessionCountAggSum: Int64? = nil,
            browserRumReplaySessionCountAggSum: Int64? = nil,
            browserRumUnitsAggSum: Int64? = nil,
            ccmAnthropicSpendLastSum: Int64? = nil,
            ccmAwsSpendLastSum: Int64? = nil,
            ccmAzureSpendLastSum: Int64? = nil,
            ccmConfluentSpendLastSum: Int64? = nil,
            ccmDatabricksSpendLastSum: Int64? = nil,
            ccmElasticSpendLastSum: Int64? = nil,
            ccmFastlySpendLastSum: Int64? = nil,
            ccmGcpSpendLastSum: Int64? = nil,
            ccmGithubSpendLastSum: Int64? = nil,
            ccmMongodbSpendLastSum: Int64? = nil,
            ccmOciSpendLastSum: Int64? = nil,
            ccmOpenaiSpendLastSum: Int64? = nil,
            ccmSnowflakeSpendLastSum: Int64? = nil,
            ccmSpendMonitoredEntLastSum: Int64? = nil,
            ccmSpendMonitoredProLastSum: Int64? = nil,
            ccmTwilioSpendLastSum: Int64? = nil,
            ciPipelineIndexedSpansAggSum: Int64? = nil,
            ciTestIndexedSpansAggSum: Int64? = nil,
            ciVisibilityItrCommittersHwmSum: Int64? = nil,
            ciVisibilityPipelineCommittersHwmSum: Int64? = nil,
            ciVisibilityTestCommittersHwmSum: Int64? = nil,
            cloudCostManagementAwsHostCountAvgSum: Int64? = nil,
            cloudCostManagementAzureHostCountAvgSum: Int64? = nil,
            cloudCostManagementGcpHostCountAvgSum: Int64? = nil,
            cloudCostManagementHostCountAvgSum: Int64? = nil,
            cloudCostManagementOciHostCountAvgSum: Int64? = nil,
            cloudSiemEventsAggSum: Int64? = nil,
            cloudSiemIndexedLogsAggSum: Int64? = nil,
            codeAnalysisSaCommittersHwmSum: Int64? = nil,
            codeAnalysisScaCommittersHwmSum: Int64? = nil,
            codeSecurityHostTop99pSum: Int64? = nil,
            containerAvgSum: Int64? = nil,
            containerExclAgentAvgSum: Int64? = nil,
            containerHwmSum: Int64? = nil,
            csmContainerEnterpriseComplianceCountAggSum: Int64? = nil,
            csmContainerEnterpriseCwsCountAggSum: Int64? = nil,
            csmContainerEnterpriseTotalCountAggSum: Int64? = nil,
            csmHostEnterpriseAasHostCountTop99pSum: Int64? = nil,
            csmHostEnterpriseAwsHostCountTop99pSum: Int64? = nil,
            csmHostEnterpriseAzureHostCountTop99pSum: Int64? = nil,
            csmHostEnterpriseComplianceHostCountTop99pSum: Int64? = nil,
            csmHostEnterpriseCwsHostCountTop99pSum: Int64? = nil,
            csmHostEnterpriseGcpHostCountTop99pSum: Int64? = nil,
            csmHostEnterpriseOciHostCountTop99pSum: Int64? = nil,
            csmHostEnterpriseTotalHostCountTop99pSum: Int64? = nil,
            csmHostProHostsAgentlessScannersAggSum: Int64? = nil,
            csmHostProHostsAgentlessScannersTop99pSum: Int64? = nil,
            csmHostProOciHostCountTop99pSum: Int64? = nil,
            cspmAasHostTop99pSum: Int64? = nil,
            cspmAwsHostTop99pSum: Int64? = nil,
            cspmAzureHostTop99pSum: Int64? = nil,
            cspmContainerAvgSum: Int64? = nil,
            cspmContainerHwmSum: Int64? = nil,
            cspmGcpHostTop99pSum: Int64? = nil,
            cspmHostTop99pSum: Int64? = nil,
            cspmHostsAgentlessScannersAggSum: Int64? = nil,
            cspmHostsAgentlessScannersTop99pSum: Int64? = nil,
            customHistoricalTsSum: Int64? = nil,
            customLiveTsSum: Int64? = nil,
            customTsSum: Int64? = nil,
            cwsContainerAvgSum: Int64? = nil,
            cwsFargateTaskAvgSum: Int64? = nil,
            cwsHostTop99pSum: Int64? = nil,
            dataJobsMonitoringHostHrAggSum: Int64? = nil,
            dataStreamMonitoringHostCountAggSum: Int64? = nil,
            dataStreamMonitoringHostCountTop99pSum: Int64? = nil,
            dbmHostTop99pSum: Int64? = nil,
            dbmQueriesAvgSum: Int64? = nil,
            doJobsMonitoringOrchestratorsJobHoursAggSum: Int64? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            ephInfraHostAgentAggSum: Int64? = nil,
            ephInfraHostAlibabaAggSum: Int64? = nil,
            ephInfraHostAwsAggSum: Int64? = nil,
            ephInfraHostAzureAggSum: Int64? = nil,
            ephInfraHostBasicAggSum: Int64? = nil,
            ephInfraHostBasicInfraBasicAgentAggSum: Int64? = nil,
            ephInfraHostBasicInfraBasicVsphereAggSum: Int64? = nil,
            ephInfraHostEntAggSum: Int64? = nil,
            ephInfraHostGcpAggSum: Int64? = nil,
            ephInfraHostHerokuAggSum: Int64? = nil,
            ephInfraHostOnlyAasAggSum: Int64? = nil,
            ephInfraHostOnlyVsphereAggSum: Int64? = nil,
            ephInfraHostOpentelemetryAggSum: Int64? = nil,
            ephInfraHostOpentelemetryApmAggSum: Int64? = nil,
            ephInfraHostProAggSum: Int64? = nil,
            ephInfraHostProplusAggSum: Int64? = nil,
            ephInfraHostProxmoxAggSum: Int64? = nil,
            errorTrackingApmErrorEventsAggSum: Int64? = nil,
            errorTrackingErrorEventsAggSum: Int64? = nil,
            errorTrackingEventsAggSum: Int64? = nil,
            errorTrackingRumErrorEventsAggSum: Int64? = nil,
            eventManagementCorrelationAggSum: Int64? = nil,
            eventManagementCorrelationCorrelatedEventsAggSum: Int64? = nil,
            eventManagementCorrelationCorrelatedRelatedEventsAggSum: Int64? = nil,
            fargateContainerProfilerProfilingFargateAvgSum: Int64? = nil,
            fargateContainerProfilerProfilingFargateEksAvgSum: Int64? = nil,
            fargateTasksCountAvgSum: Int64? = nil,
            fargateTasksCountHwmSum: Int64? = nil,
            featureFlagsConfigRequestsAggSum: Int64? = nil,
            flexLogsComputeLargeAvgSum: Int64? = nil,
            flexLogsComputeMediumAvgSum: Int64? = nil,
            flexLogsComputeSmallAvgSum: Int64? = nil,
            flexLogsComputeXlargeAvgSum: Int64? = nil,
            flexLogsComputeXsmallAvgSum: Int64? = nil,
            flexLogsStarterAvgSum: Int64? = nil,
            flexLogsStarterStorageIndexAvgSum: Int64? = nil,
            flexLogsStarterStorageRetentionAdjustmentAvgSum: Int64? = nil,
            flexStoredLogsAvgSum: Int64? = nil,
            forwardingEventsBytesAggSum: Int64? = nil,
            gcpHostTop99pSum: Int64? = nil,
            herokuHostTop99pSum: Int64? = nil,
            incidentManagementMonthlyActiveUsersHwmSum: Int64? = nil,
            incidentManagementSeatsHwmSum: Int64? = nil,
            indexedEventsCountAggSum: Int64? = nil,
            indexedPointsAggSum: Int64? = nil,
            infraCpuAggSum: Int64? = nil,
            infraCpuAvgSum: Int64? = nil,
            infraCpuDefaultInfraHostVcpuAgentAggSum: Int64? = nil,
            infraCpuDefaultInfraHostVcpuAgentAvgSum: Int64? = nil,
            infraCpuDefaultInfraHostVcpuAgentBasicAggSum: Int64? = nil,
            infraCpuDefaultInfraHostVcpuAgentBasicAvgSum: Int64? = nil,
            infraCpuDefaultInfraHostVcpuAwsAggSum: Int64? = nil,
            infraCpuDefaultInfraHostVcpuAwsAvgSum: Int64? = nil,
            infraCpuDefaultInfraHostVcpuAzureAggSum: Int64? = nil,
            infraCpuDefaultInfraHostVcpuAzureAvgSum: Int64? = nil,
            infraCpuDefaultInfraHostVcpuGcpAggSum: Int64? = nil,
            infraCpuDefaultInfraHostVcpuGcpAvgSum: Int64? = nil,
            infraCpuDefaultInfraHostVcpuNutanixAggSum: Int64? = nil,
            infraCpuDefaultInfraHostVcpuNutanixAvgSum: Int64? = nil,
            infraCpuDefaultInfraHostVcpuNutanixBasicAggSum: Int64? = nil,
            infraCpuDefaultInfraHostVcpuNutanixBasicAvgSum: Int64? = nil,
            infraCpuDefaultInfraHostVcpuOpentelemetryAggSum: Int64? = nil,
            infraCpuDefaultInfraHostVcpuOpentelemetryAvgSum: Int64? = nil,
            infraCpuObservedInfraHostVcpuAgentAggSum: Int64? = nil,
            infraCpuObservedInfraHostVcpuAgentAvgSum: Int64? = nil,
            infraCpuObservedInfraHostVcpuAwsAggSum: Int64? = nil,
            infraCpuObservedInfraHostVcpuAwsAvgSum: Int64? = nil,
            infraCpuObservedInfraHostVcpuAzureAggSum: Int64? = nil,
            infraCpuObservedInfraHostVcpuAzureAvgSum: Int64? = nil,
            infraCpuObservedInfraHostVcpuGcpAggSum: Int64? = nil,
            infraCpuObservedInfraHostVcpuGcpAvgSum: Int64? = nil,
            infraCpuObservedInfraHostVcpuNutanixAggSum: Int64? = nil,
            infraCpuObservedInfraHostVcpuNutanixAvgSum: Int64? = nil,
            infraCpuObservedInfraHostVcpuOpentelemetryAggSum: Int64? = nil,
            infraCpuObservedInfraHostVcpuOpentelemetryAvgSum: Int64? = nil,
            infraEdgeMonitoringDevicesTop99pSum: Int64? = nil,
            infraHostBasicInfraBasicAgentTop99pSum: Int64? = nil,
            infraHostBasicInfraBasicVsphereTop99pSum: Int64? = nil,
            infraHostBasicTop99pSum: Int64? = nil,
            infraHostTop99pSum: Int64? = nil,
            infraStorageMgmtObjectsCountAvgSum: Int64? = nil,
            ingestPointsAggSum: Int64? = nil,
            ingestedEventsBytesAggSum: Int64? = nil,
            iotApmHostAggSum: Int64? = nil,
            iotApmHostTop99pSum: Int64? = nil,
            iotDeviceAggSum: Int64? = nil,
            iotDeviceTop99pSum: Int64? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            liveIndexedEventsAggSum: Int64? = nil,
            liveIngestedBytesAggSum: Int64? = nil,
            llmObservability15DayRetentionSpansAggSum: Int64? = nil,
            llmObservability30DayRetentionSpansAggSum: Int64? = nil,
            llmObservability60DayRetentionSpansAggSum: Int64? = nil,
            llmObservability90DayRetentionSpansAggSum: Int64? = nil,
            llmObservabilityAggSum: Int64? = nil,
            llmObservabilityMinSpendAggSum: Int64? = nil,
            logsArchiveSearchGbScannedAggSum: Int64? = nil,
            logsByRetention: Datadog.LogsByRetention? = nil,
            metricNamesAggSum: Int64? = nil,
            mobileRumLiteSessionCountAggSum: Int64? = nil,
            mobileRumSessionCountAggSum: Int64? = nil,
            mobileRumSessionCountAndroidAggSum: Int64? = nil,
            mobileRumSessionCountFlutterAggSum: Int64? = nil,
            mobileRumSessionCountIosAggSum: Int64? = nil,
            mobileRumSessionCountReactnativeAggSum: Int64? = nil,
            mobileRumSessionCountRokuAggSum: Int64? = nil,
            mobileRumUnitsAggSum: Int64? = nil,
            ndmNetflowEventsAggSum: Int64? = nil,
            netflowIndexedEventsCountAggSum: Int64? = nil,
            networkDeviceWirelessTop99pSum: Int64? = nil,
            networkPathAggSum: Int64? = nil,
            npmHostTop99pSum: Int64? = nil,
            observabilityPipelinesBytesProcessedAggSum: Int64? = nil,
            ociHostAggSum: Int64? = nil,
            ociHostTop99pSum: Int64? = nil,
            onCallSeatHwmSum: Int64? = nil,
            onlineArchiveEventsCountAggSum: Int64? = nil,
            opentelemetryApmHostTop99pSum: Int64? = nil,
            opentelemetryHostTop99pSum: Int64? = nil,
            productAnalyticsAggSum: Int64? = nil,
            profilingAasCountTop99pSum: Int64? = nil,
            profilingContainerAgentCountAvg: Int64? = nil,
            profilingHostCountTop99pSum: Int64? = nil,
            proxmoxHostAggSum: Int64? = nil,
            proxmoxHostTop99pSum: Int64? = nil,
            publishedAppHwmSum: Int64? = nil,
            rehydratedIndexedEventsAggSum: Int64? = nil,
            rehydratedIngestedBytesAggSum: Int64? = nil,
            rumBrowserAndMobileSessionCount: Int64? = nil,
            rumBrowserLegacySessionCountAggSum: Int64? = nil,
            rumBrowserLiteSessionCountAggSum: Int64? = nil,
            rumBrowserReplaySessionCountAggSum: Int64? = nil,
            rumIndexedSessionsAggSum: Int64? = nil,
            rumIngestedSessionsAggSum: Int64? = nil,
            rumLiteSessionCountAggSum: Int64? = nil,
            rumMobileLegacySessionCountAndroidAggSum: Int64? = nil,
            rumMobileLegacySessionCountFlutterAggSum: Int64? = nil,
            rumMobileLegacySessionCountIosAggSum: Int64? = nil,
            rumMobileLegacySessionCountReactnativeAggSum: Int64? = nil,
            rumMobileLegacySessionCountRokuAggSum: Int64? = nil,
            rumMobileLiteSessionCountAndroidAggSum: Int64? = nil,
            rumMobileLiteSessionCountFlutterAggSum: Int64? = nil,
            rumMobileLiteSessionCountIosAggSum: Int64? = nil,
            rumMobileLiteSessionCountKotlinmultiplatformAggSum: Int64? = nil,
            rumMobileLiteSessionCountReactnativeAggSum: Int64? = nil,
            rumMobileLiteSessionCountRokuAggSum: Int64? = nil,
            rumMobileLiteSessionCountUnityAggSum: Int64? = nil,
            rumMobileReplaySessionCountAndroidAggSum: Int64? = nil,
            rumMobileReplaySessionCountIosAggSum: Int64? = nil,
            rumMobileReplaySessionCountKotlinmultiplatformAggSum: Int64? = nil,
            rumMobileReplaySessionCountReactnativeAggSum: Int64? = nil,
            rumReplaySessionCountAggSum: Int64? = nil,
            rumSessionCountAggSum: Int64? = nil,
            rumSessionReplayAddOnAggSum: Int64? = nil,
            rumTotalSessionCountAggSum: Int64? = nil,
            rumUnitsAggSum: Int64? = nil,
            scaFargateCountAvgSum: Int64? = nil,
            scaFargateCountHwmSum: Int64? = nil,
            sdsApmScannedBytesSum: Int64? = nil,
            sdsEventsScannedBytesSum: Int64? = nil,
            sdsLogsScannedBytesSum: Int64? = nil,
            sdsRumScannedBytesSum: Int64? = nil,
            sdsTotalScannedBytesSum: Int64? = nil,
            serverlessAppsApmApmAzureAppserviceInstancesAvgSum: Int64? = nil,
            serverlessAppsApmApmAzureAzurefunctionInstancesAvgSum: Int64? = nil,
            serverlessAppsApmApmAzureContainerappInstancesAvgSum: Int64? = nil,
            serverlessAppsApmApmFargateEcsTasksAvgSum: Int64? = nil,
            serverlessAppsApmApmGcpCloudfunctionInstancesAvgSum: Int64? = nil,
            serverlessAppsApmApmGcpCloudrunInstancesAvgSum: Int64? = nil,
            serverlessAppsApmApmGcpGkeAutopilotPodsAvgSum: Int64? = nil,
            serverlessAppsApmAvgSum: Int64? = nil,
            serverlessAppsApmExclFargateApmAzureAppserviceInstancesAvgSum: Int64? = nil,
            serverlessAppsApmExclFargateApmAzureAzurefunctionInstancesAvgSum: Int64? = nil,
            serverlessAppsApmExclFargateApmAzureContainerappInstancesAvgSum: Int64? = nil,
            serverlessAppsApmExclFargateApmGcpCloudfunctionInstancesAvgSum: Int64? = nil,
            serverlessAppsApmExclFargateApmGcpCloudrunInstancesAvgSum: Int64? = nil,
            serverlessAppsApmExclFargateApmGcpGkeAutopilotPodsAvgSum: Int64? = nil,
            serverlessAppsApmExclFargateAvgSum: Int64? = nil,
            serverlessAppsAzureContainerAppInstancesAvgSum: Int64? = nil,
            serverlessAppsAzureCountAvgSum: Int64? = nil,
            serverlessAppsAzureFunctionAppInstancesAvgSum: Int64? = nil,
            serverlessAppsAzureWebAppInstancesAvgSum: Int64? = nil,
            serverlessAppsDsmFargateTasksAvgSum: Int64? = nil,
            serverlessAppsEcsAvgSum: Int64? = nil,
            serverlessAppsEksAvgSum: Int64? = nil,
            serverlessAppsExclFargateAvgSum: Int64? = nil,
            serverlessAppsExclFargateAzureContainerAppInstancesAvgSum: Int64? = nil,
            serverlessAppsExclFargateAzureFunctionAppInstancesAvgSum: Int64? = nil,
            serverlessAppsExclFargateAzureWebAppInstancesAvgSum: Int64? = nil,
            serverlessAppsExclFargateGoogleCloudFunctionsInstancesAvgSum: Int64? = nil,
            serverlessAppsExclFargateGoogleCloudRunInstancesAvgSum: Int64? = nil,
            serverlessAppsExclFargateInfraGcpGkeAutopilotPodsAvgSum: Int64? = nil,
            serverlessAppsGoogleCloudFunctionsInstancesAvgSum: Int64? = nil,
            serverlessAppsGoogleCloudRunInstancesAvgSum: Int64? = nil,
            serverlessAppsGoogleCountAvgSum: Int64? = nil,
            serverlessAppsInfraGcpGkeAutopilotPodsAvgSum: Int64? = nil,
            serverlessAppsTotalCountAvgSum: Int64? = nil,
            siem12MoRetentionAggSum: Int64? = nil,
            siem6MoRetentionAggSum: Int64? = nil,
            siemAnalyzedLogsAddOnCountAggSum: Int64? = nil,
            snmpDeviceCountAggSum: Int64? = nil,
            snmpDeviceCountTop99pSum: Int64? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            syntheticsBrowserCheckCallsCountAggSum: Int64? = nil,
            syntheticsCheckCallsCountAggSum: Int64? = nil,
            syntheticsMobileTestRunsAggSum: Int64? = nil,
            syntheticsParallelTestingMaxSlotsHwmSum: Int64? = nil,
            traceSearchIndexedEventsCountAggSum: Int64? = nil,
            twolIngestedEventsBytesAggSum: Int64? = nil,
            universalServiceMonitoringHostTop99pSum: Int64? = nil,
            usage: [Datadog.UsageSummaryDate]? = nil,
            vsphereHostTop99pSum: Int64? = nil,
            vulnManagementHostCountTop99pSum: Int64? = nil,
            workflowExecutionsUsageAggSum: Int64? = nil
        ) {
            self.agentHostTop99pSum = agentHostTop99pSum
            self.aiCreditsAgentBuilderAiCreditsAggSum = aiCreditsAgentBuilderAiCreditsAggSum
            self.aiCreditsAggSum = aiCreditsAggSum
            self.aiCreditsBitsAssistantAiCreditsAggSum = aiCreditsBitsAssistantAiCreditsAggSum
            self.aiCreditsBitsDevAiCreditsAggSum = aiCreditsBitsDevAiCreditsAggSum
            self.aiCreditsBitsSreAiCreditsAggSum = aiCreditsBitsSreAiCreditsAggSum
            self.apmAzureAppServiceHostTop99pSum = apmAzureAppServiceHostTop99pSum
            self.apmDevsecopsHostTop99pSum = apmDevsecopsHostTop99pSum
            self.apmEnterpriseStandaloneHostsTop99pSum = apmEnterpriseStandaloneHostsTop99pSum
            self.apmFargateCountAvgSum = apmFargateCountAvgSum
            self.apmHostTop99pSum = apmHostTop99pSum
            self.apmProStandaloneHostsTop99pSum = apmProStandaloneHostsTop99pSum
            self.appsecFargateCountAvgSum = appsecFargateCountAvgSum
            self.asmServerlessAggSum = asmServerlessAggSum
            self.auditLogsLinesIndexedAggSum = auditLogsLinesIndexedAggSum
            self.auditTrailEnabledHwmSum = auditTrailEnabledHwmSum
            self.auditTrailEventForwardingEventsAggSum = auditTrailEventForwardingEventsAggSum
            self.avgProfiledFargateTasksSum = avgProfiledFargateTasksSum
            self.awsHostTop99pSum = awsHostTop99pSum
            self.awsLambdaFuncCount = awsLambdaFuncCount
            self.awsLambdaInvocationsSum = awsLambdaInvocationsSum
            self.azureAppServiceTop99pSum = azureAppServiceTop99pSum
            self.azureHostTop99pSum = azureHostTop99pSum
            self.billableIngestedBytesAggSum = billableIngestedBytesAggSum
            self.bitsAiInvestigationsAggSum = bitsAiInvestigationsAggSum
            self.browserRumLiteSessionCountAggSum = browserRumLiteSessionCountAggSum
            self.browserRumReplaySessionCountAggSum = browserRumReplaySessionCountAggSum
            self.browserRumUnitsAggSum = browserRumUnitsAggSum
            self.ccmAnthropicSpendLastSum = ccmAnthropicSpendLastSum
            self.ccmAwsSpendLastSum = ccmAwsSpendLastSum
            self.ccmAzureSpendLastSum = ccmAzureSpendLastSum
            self.ccmConfluentSpendLastSum = ccmConfluentSpendLastSum
            self.ccmDatabricksSpendLastSum = ccmDatabricksSpendLastSum
            self.ccmElasticSpendLastSum = ccmElasticSpendLastSum
            self.ccmFastlySpendLastSum = ccmFastlySpendLastSum
            self.ccmGcpSpendLastSum = ccmGcpSpendLastSum
            self.ccmGithubSpendLastSum = ccmGithubSpendLastSum
            self.ccmMongodbSpendLastSum = ccmMongodbSpendLastSum
            self.ccmOciSpendLastSum = ccmOciSpendLastSum
            self.ccmOpenaiSpendLastSum = ccmOpenaiSpendLastSum
            self.ccmSnowflakeSpendLastSum = ccmSnowflakeSpendLastSum
            self.ccmSpendMonitoredEntLastSum = ccmSpendMonitoredEntLastSum
            self.ccmSpendMonitoredProLastSum = ccmSpendMonitoredProLastSum
            self.ccmTwilioSpendLastSum = ccmTwilioSpendLastSum
            self.ciPipelineIndexedSpansAggSum = ciPipelineIndexedSpansAggSum
            self.ciTestIndexedSpansAggSum = ciTestIndexedSpansAggSum
            self.ciVisibilityItrCommittersHwmSum = ciVisibilityItrCommittersHwmSum
            self.ciVisibilityPipelineCommittersHwmSum = ciVisibilityPipelineCommittersHwmSum
            self.ciVisibilityTestCommittersHwmSum = ciVisibilityTestCommittersHwmSum
            self.cloudCostManagementAwsHostCountAvgSum = cloudCostManagementAwsHostCountAvgSum
            self.cloudCostManagementAzureHostCountAvgSum = cloudCostManagementAzureHostCountAvgSum
            self.cloudCostManagementGcpHostCountAvgSum = cloudCostManagementGcpHostCountAvgSum
            self.cloudCostManagementHostCountAvgSum = cloudCostManagementHostCountAvgSum
            self.cloudCostManagementOciHostCountAvgSum = cloudCostManagementOciHostCountAvgSum
            self.cloudSiemEventsAggSum = cloudSiemEventsAggSum
            self.cloudSiemIndexedLogsAggSum = cloudSiemIndexedLogsAggSum
            self.codeAnalysisSaCommittersHwmSum = codeAnalysisSaCommittersHwmSum
            self.codeAnalysisScaCommittersHwmSum = codeAnalysisScaCommittersHwmSum
            self.codeSecurityHostTop99pSum = codeSecurityHostTop99pSum
            self.containerAvgSum = containerAvgSum
            self.containerExclAgentAvgSum = containerExclAgentAvgSum
            self.containerHwmSum = containerHwmSum
            self.csmContainerEnterpriseComplianceCountAggSum = csmContainerEnterpriseComplianceCountAggSum
            self.csmContainerEnterpriseCwsCountAggSum = csmContainerEnterpriseCwsCountAggSum
            self.csmContainerEnterpriseTotalCountAggSum = csmContainerEnterpriseTotalCountAggSum
            self.csmHostEnterpriseAasHostCountTop99pSum = csmHostEnterpriseAasHostCountTop99pSum
            self.csmHostEnterpriseAwsHostCountTop99pSum = csmHostEnterpriseAwsHostCountTop99pSum
            self.csmHostEnterpriseAzureHostCountTop99pSum = csmHostEnterpriseAzureHostCountTop99pSum
            self.csmHostEnterpriseComplianceHostCountTop99pSum = csmHostEnterpriseComplianceHostCountTop99pSum
            self.csmHostEnterpriseCwsHostCountTop99pSum = csmHostEnterpriseCwsHostCountTop99pSum
            self.csmHostEnterpriseGcpHostCountTop99pSum = csmHostEnterpriseGcpHostCountTop99pSum
            self.csmHostEnterpriseOciHostCountTop99pSum = csmHostEnterpriseOciHostCountTop99pSum
            self.csmHostEnterpriseTotalHostCountTop99pSum = csmHostEnterpriseTotalHostCountTop99pSum
            self.csmHostProHostsAgentlessScannersAggSum = csmHostProHostsAgentlessScannersAggSum
            self.csmHostProHostsAgentlessScannersTop99pSum = csmHostProHostsAgentlessScannersTop99pSum
            self.csmHostProOciHostCountTop99pSum = csmHostProOciHostCountTop99pSum
            self.cspmAasHostTop99pSum = cspmAasHostTop99pSum
            self.cspmAwsHostTop99pSum = cspmAwsHostTop99pSum
            self.cspmAzureHostTop99pSum = cspmAzureHostTop99pSum
            self.cspmContainerAvgSum = cspmContainerAvgSum
            self.cspmContainerHwmSum = cspmContainerHwmSum
            self.cspmGcpHostTop99pSum = cspmGcpHostTop99pSum
            self.cspmHostTop99pSum = cspmHostTop99pSum
            self.cspmHostsAgentlessScannersAggSum = cspmHostsAgentlessScannersAggSum
            self.cspmHostsAgentlessScannersTop99pSum = cspmHostsAgentlessScannersTop99pSum
            self.customHistoricalTsSum = customHistoricalTsSum
            self.customLiveTsSum = customLiveTsSum
            self.customTsSum = customTsSum
            self.cwsContainerAvgSum = cwsContainerAvgSum
            self.cwsFargateTaskAvgSum = cwsFargateTaskAvgSum
            self.cwsHostTop99pSum = cwsHostTop99pSum
            self.dataJobsMonitoringHostHrAggSum = dataJobsMonitoringHostHrAggSum
            self.dataStreamMonitoringHostCountAggSum = dataStreamMonitoringHostCountAggSum
            self.dataStreamMonitoringHostCountTop99pSum = dataStreamMonitoringHostCountTop99pSum
            self.dbmHostTop99pSum = dbmHostTop99pSum
            self.dbmQueriesAvgSum = dbmQueriesAvgSum
            self.doJobsMonitoringOrchestratorsJobHoursAggSum = doJobsMonitoringOrchestratorsJobHoursAggSum
            self.endDate = endDate
            self.ephInfraHostAgentAggSum = ephInfraHostAgentAggSum
            self.ephInfraHostAlibabaAggSum = ephInfraHostAlibabaAggSum
            self.ephInfraHostAwsAggSum = ephInfraHostAwsAggSum
            self.ephInfraHostAzureAggSum = ephInfraHostAzureAggSum
            self.ephInfraHostBasicAggSum = ephInfraHostBasicAggSum
            self.ephInfraHostBasicInfraBasicAgentAggSum = ephInfraHostBasicInfraBasicAgentAggSum
            self.ephInfraHostBasicInfraBasicVsphereAggSum = ephInfraHostBasicInfraBasicVsphereAggSum
            self.ephInfraHostEntAggSum = ephInfraHostEntAggSum
            self.ephInfraHostGcpAggSum = ephInfraHostGcpAggSum
            self.ephInfraHostHerokuAggSum = ephInfraHostHerokuAggSum
            self.ephInfraHostOnlyAasAggSum = ephInfraHostOnlyAasAggSum
            self.ephInfraHostOnlyVsphereAggSum = ephInfraHostOnlyVsphereAggSum
            self.ephInfraHostOpentelemetryAggSum = ephInfraHostOpentelemetryAggSum
            self.ephInfraHostOpentelemetryApmAggSum = ephInfraHostOpentelemetryApmAggSum
            self.ephInfraHostProAggSum = ephInfraHostProAggSum
            self.ephInfraHostProplusAggSum = ephInfraHostProplusAggSum
            self.ephInfraHostProxmoxAggSum = ephInfraHostProxmoxAggSum
            self.errorTrackingApmErrorEventsAggSum = errorTrackingApmErrorEventsAggSum
            self.errorTrackingErrorEventsAggSum = errorTrackingErrorEventsAggSum
            self.errorTrackingEventsAggSum = errorTrackingEventsAggSum
            self.errorTrackingRumErrorEventsAggSum = errorTrackingRumErrorEventsAggSum
            self.eventManagementCorrelationAggSum = eventManagementCorrelationAggSum
            self.eventManagementCorrelationCorrelatedEventsAggSum = eventManagementCorrelationCorrelatedEventsAggSum
            self.eventManagementCorrelationCorrelatedRelatedEventsAggSum = eventManagementCorrelationCorrelatedRelatedEventsAggSum
            self.fargateContainerProfilerProfilingFargateAvgSum = fargateContainerProfilerProfilingFargateAvgSum
            self.fargateContainerProfilerProfilingFargateEksAvgSum = fargateContainerProfilerProfilingFargateEksAvgSum
            self.fargateTasksCountAvgSum = fargateTasksCountAvgSum
            self.fargateTasksCountHwmSum = fargateTasksCountHwmSum
            self.featureFlagsConfigRequestsAggSum = featureFlagsConfigRequestsAggSum
            self.flexLogsComputeLargeAvgSum = flexLogsComputeLargeAvgSum
            self.flexLogsComputeMediumAvgSum = flexLogsComputeMediumAvgSum
            self.flexLogsComputeSmallAvgSum = flexLogsComputeSmallAvgSum
            self.flexLogsComputeXlargeAvgSum = flexLogsComputeXlargeAvgSum
            self.flexLogsComputeXsmallAvgSum = flexLogsComputeXsmallAvgSum
            self.flexLogsStarterAvgSum = flexLogsStarterAvgSum
            self.flexLogsStarterStorageIndexAvgSum = flexLogsStarterStorageIndexAvgSum
            self.flexLogsStarterStorageRetentionAdjustmentAvgSum = flexLogsStarterStorageRetentionAdjustmentAvgSum
            self.flexStoredLogsAvgSum = flexStoredLogsAvgSum
            self.forwardingEventsBytesAggSum = forwardingEventsBytesAggSum
            self.gcpHostTop99pSum = gcpHostTop99pSum
            self.herokuHostTop99pSum = herokuHostTop99pSum
            self.incidentManagementMonthlyActiveUsersHwmSum = incidentManagementMonthlyActiveUsersHwmSum
            self.incidentManagementSeatsHwmSum = incidentManagementSeatsHwmSum
            self.indexedEventsCountAggSum = indexedEventsCountAggSum
            self.indexedPointsAggSum = indexedPointsAggSum
            self.infraCpuAggSum = infraCpuAggSum
            self.infraCpuAvgSum = infraCpuAvgSum
            self.infraCpuDefaultInfraHostVcpuAgentAggSum = infraCpuDefaultInfraHostVcpuAgentAggSum
            self.infraCpuDefaultInfraHostVcpuAgentAvgSum = infraCpuDefaultInfraHostVcpuAgentAvgSum
            self.infraCpuDefaultInfraHostVcpuAgentBasicAggSum = infraCpuDefaultInfraHostVcpuAgentBasicAggSum
            self.infraCpuDefaultInfraHostVcpuAgentBasicAvgSum = infraCpuDefaultInfraHostVcpuAgentBasicAvgSum
            self.infraCpuDefaultInfraHostVcpuAwsAggSum = infraCpuDefaultInfraHostVcpuAwsAggSum
            self.infraCpuDefaultInfraHostVcpuAwsAvgSum = infraCpuDefaultInfraHostVcpuAwsAvgSum
            self.infraCpuDefaultInfraHostVcpuAzureAggSum = infraCpuDefaultInfraHostVcpuAzureAggSum
            self.infraCpuDefaultInfraHostVcpuAzureAvgSum = infraCpuDefaultInfraHostVcpuAzureAvgSum
            self.infraCpuDefaultInfraHostVcpuGcpAggSum = infraCpuDefaultInfraHostVcpuGcpAggSum
            self.infraCpuDefaultInfraHostVcpuGcpAvgSum = infraCpuDefaultInfraHostVcpuGcpAvgSum
            self.infraCpuDefaultInfraHostVcpuNutanixAggSum = infraCpuDefaultInfraHostVcpuNutanixAggSum
            self.infraCpuDefaultInfraHostVcpuNutanixAvgSum = infraCpuDefaultInfraHostVcpuNutanixAvgSum
            self.infraCpuDefaultInfraHostVcpuNutanixBasicAggSum = infraCpuDefaultInfraHostVcpuNutanixBasicAggSum
            self.infraCpuDefaultInfraHostVcpuNutanixBasicAvgSum = infraCpuDefaultInfraHostVcpuNutanixBasicAvgSum
            self.infraCpuDefaultInfraHostVcpuOpentelemetryAggSum = infraCpuDefaultInfraHostVcpuOpentelemetryAggSum
            self.infraCpuDefaultInfraHostVcpuOpentelemetryAvgSum = infraCpuDefaultInfraHostVcpuOpentelemetryAvgSum
            self.infraCpuObservedInfraHostVcpuAgentAggSum = infraCpuObservedInfraHostVcpuAgentAggSum
            self.infraCpuObservedInfraHostVcpuAgentAvgSum = infraCpuObservedInfraHostVcpuAgentAvgSum
            self.infraCpuObservedInfraHostVcpuAwsAggSum = infraCpuObservedInfraHostVcpuAwsAggSum
            self.infraCpuObservedInfraHostVcpuAwsAvgSum = infraCpuObservedInfraHostVcpuAwsAvgSum
            self.infraCpuObservedInfraHostVcpuAzureAggSum = infraCpuObservedInfraHostVcpuAzureAggSum
            self.infraCpuObservedInfraHostVcpuAzureAvgSum = infraCpuObservedInfraHostVcpuAzureAvgSum
            self.infraCpuObservedInfraHostVcpuGcpAggSum = infraCpuObservedInfraHostVcpuGcpAggSum
            self.infraCpuObservedInfraHostVcpuGcpAvgSum = infraCpuObservedInfraHostVcpuGcpAvgSum
            self.infraCpuObservedInfraHostVcpuNutanixAggSum = infraCpuObservedInfraHostVcpuNutanixAggSum
            self.infraCpuObservedInfraHostVcpuNutanixAvgSum = infraCpuObservedInfraHostVcpuNutanixAvgSum
            self.infraCpuObservedInfraHostVcpuOpentelemetryAggSum = infraCpuObservedInfraHostVcpuOpentelemetryAggSum
            self.infraCpuObservedInfraHostVcpuOpentelemetryAvgSum = infraCpuObservedInfraHostVcpuOpentelemetryAvgSum
            self.infraEdgeMonitoringDevicesTop99pSum = infraEdgeMonitoringDevicesTop99pSum
            self.infraHostBasicInfraBasicAgentTop99pSum = infraHostBasicInfraBasicAgentTop99pSum
            self.infraHostBasicInfraBasicVsphereTop99pSum = infraHostBasicInfraBasicVsphereTop99pSum
            self.infraHostBasicTop99pSum = infraHostBasicTop99pSum
            self.infraHostTop99pSum = infraHostTop99pSum
            self.infraStorageMgmtObjectsCountAvgSum = infraStorageMgmtObjectsCountAvgSum
            self.ingestPointsAggSum = ingestPointsAggSum
            self.ingestedEventsBytesAggSum = ingestedEventsBytesAggSum
            self.iotApmHostAggSum = iotApmHostAggSum
            self.iotApmHostTop99pSum = iotApmHostTop99pSum
            self.iotDeviceAggSum = iotDeviceAggSum
            self.iotDeviceTop99pSum = iotDeviceTop99pSum
            self.lastUpdated = lastUpdated
            self.liveIndexedEventsAggSum = liveIndexedEventsAggSum
            self.liveIngestedBytesAggSum = liveIngestedBytesAggSum
            self.llmObservability15DayRetentionSpansAggSum = llmObservability15DayRetentionSpansAggSum
            self.llmObservability30DayRetentionSpansAggSum = llmObservability30DayRetentionSpansAggSum
            self.llmObservability60DayRetentionSpansAggSum = llmObservability60DayRetentionSpansAggSum
            self.llmObservability90DayRetentionSpansAggSum = llmObservability90DayRetentionSpansAggSum
            self.llmObservabilityAggSum = llmObservabilityAggSum
            self.llmObservabilityMinSpendAggSum = llmObservabilityMinSpendAggSum
            self.logsArchiveSearchGbScannedAggSum = logsArchiveSearchGbScannedAggSum
            self.logsByRetention = logsByRetention
            self.metricNamesAggSum = metricNamesAggSum
            self.mobileRumLiteSessionCountAggSum = mobileRumLiteSessionCountAggSum
            self.mobileRumSessionCountAggSum = mobileRumSessionCountAggSum
            self.mobileRumSessionCountAndroidAggSum = mobileRumSessionCountAndroidAggSum
            self.mobileRumSessionCountFlutterAggSum = mobileRumSessionCountFlutterAggSum
            self.mobileRumSessionCountIosAggSum = mobileRumSessionCountIosAggSum
            self.mobileRumSessionCountReactnativeAggSum = mobileRumSessionCountReactnativeAggSum
            self.mobileRumSessionCountRokuAggSum = mobileRumSessionCountRokuAggSum
            self.mobileRumUnitsAggSum = mobileRumUnitsAggSum
            self.ndmNetflowEventsAggSum = ndmNetflowEventsAggSum
            self.netflowIndexedEventsCountAggSum = netflowIndexedEventsCountAggSum
            self.networkDeviceWirelessTop99pSum = networkDeviceWirelessTop99pSum
            self.networkPathAggSum = networkPathAggSum
            self.npmHostTop99pSum = npmHostTop99pSum
            self.observabilityPipelinesBytesProcessedAggSum = observabilityPipelinesBytesProcessedAggSum
            self.ociHostAggSum = ociHostAggSum
            self.ociHostTop99pSum = ociHostTop99pSum
            self.onCallSeatHwmSum = onCallSeatHwmSum
            self.onlineArchiveEventsCountAggSum = onlineArchiveEventsCountAggSum
            self.opentelemetryApmHostTop99pSum = opentelemetryApmHostTop99pSum
            self.opentelemetryHostTop99pSum = opentelemetryHostTop99pSum
            self.productAnalyticsAggSum = productAnalyticsAggSum
            self.profilingAasCountTop99pSum = profilingAasCountTop99pSum
            self.profilingContainerAgentCountAvg = profilingContainerAgentCountAvg
            self.profilingHostCountTop99pSum = profilingHostCountTop99pSum
            self.proxmoxHostAggSum = proxmoxHostAggSum
            self.proxmoxHostTop99pSum = proxmoxHostTop99pSum
            self.publishedAppHwmSum = publishedAppHwmSum
            self.rehydratedIndexedEventsAggSum = rehydratedIndexedEventsAggSum
            self.rehydratedIngestedBytesAggSum = rehydratedIngestedBytesAggSum
            self.rumBrowserAndMobileSessionCount = rumBrowserAndMobileSessionCount
            self.rumBrowserLegacySessionCountAggSum = rumBrowserLegacySessionCountAggSum
            self.rumBrowserLiteSessionCountAggSum = rumBrowserLiteSessionCountAggSum
            self.rumBrowserReplaySessionCountAggSum = rumBrowserReplaySessionCountAggSum
            self.rumIndexedSessionsAggSum = rumIndexedSessionsAggSum
            self.rumIngestedSessionsAggSum = rumIngestedSessionsAggSum
            self.rumLiteSessionCountAggSum = rumLiteSessionCountAggSum
            self.rumMobileLegacySessionCountAndroidAggSum = rumMobileLegacySessionCountAndroidAggSum
            self.rumMobileLegacySessionCountFlutterAggSum = rumMobileLegacySessionCountFlutterAggSum
            self.rumMobileLegacySessionCountIosAggSum = rumMobileLegacySessionCountIosAggSum
            self.rumMobileLegacySessionCountReactnativeAggSum = rumMobileLegacySessionCountReactnativeAggSum
            self.rumMobileLegacySessionCountRokuAggSum = rumMobileLegacySessionCountRokuAggSum
            self.rumMobileLiteSessionCountAndroidAggSum = rumMobileLiteSessionCountAndroidAggSum
            self.rumMobileLiteSessionCountFlutterAggSum = rumMobileLiteSessionCountFlutterAggSum
            self.rumMobileLiteSessionCountIosAggSum = rumMobileLiteSessionCountIosAggSum
            self.rumMobileLiteSessionCountKotlinmultiplatformAggSum = rumMobileLiteSessionCountKotlinmultiplatformAggSum
            self.rumMobileLiteSessionCountReactnativeAggSum = rumMobileLiteSessionCountReactnativeAggSum
            self.rumMobileLiteSessionCountRokuAggSum = rumMobileLiteSessionCountRokuAggSum
            self.rumMobileLiteSessionCountUnityAggSum = rumMobileLiteSessionCountUnityAggSum
            self.rumMobileReplaySessionCountAndroidAggSum = rumMobileReplaySessionCountAndroidAggSum
            self.rumMobileReplaySessionCountIosAggSum = rumMobileReplaySessionCountIosAggSum
            self.rumMobileReplaySessionCountKotlinmultiplatformAggSum = rumMobileReplaySessionCountKotlinmultiplatformAggSum
            self.rumMobileReplaySessionCountReactnativeAggSum = rumMobileReplaySessionCountReactnativeAggSum
            self.rumReplaySessionCountAggSum = rumReplaySessionCountAggSum
            self.rumSessionCountAggSum = rumSessionCountAggSum
            self.rumSessionReplayAddOnAggSum = rumSessionReplayAddOnAggSum
            self.rumTotalSessionCountAggSum = rumTotalSessionCountAggSum
            self.rumUnitsAggSum = rumUnitsAggSum
            self.scaFargateCountAvgSum = scaFargateCountAvgSum
            self.scaFargateCountHwmSum = scaFargateCountHwmSum
            self.sdsApmScannedBytesSum = sdsApmScannedBytesSum
            self.sdsEventsScannedBytesSum = sdsEventsScannedBytesSum
            self.sdsLogsScannedBytesSum = sdsLogsScannedBytesSum
            self.sdsRumScannedBytesSum = sdsRumScannedBytesSum
            self.sdsTotalScannedBytesSum = sdsTotalScannedBytesSum
            self.serverlessAppsApmApmAzureAppserviceInstancesAvgSum = serverlessAppsApmApmAzureAppserviceInstancesAvgSum
            self.serverlessAppsApmApmAzureAzurefunctionInstancesAvgSum = serverlessAppsApmApmAzureAzurefunctionInstancesAvgSum
            self.serverlessAppsApmApmAzureContainerappInstancesAvgSum = serverlessAppsApmApmAzureContainerappInstancesAvgSum
            self.serverlessAppsApmApmFargateEcsTasksAvgSum = serverlessAppsApmApmFargateEcsTasksAvgSum
            self.serverlessAppsApmApmGcpCloudfunctionInstancesAvgSum = serverlessAppsApmApmGcpCloudfunctionInstancesAvgSum
            self.serverlessAppsApmApmGcpCloudrunInstancesAvgSum = serverlessAppsApmApmGcpCloudrunInstancesAvgSum
            self.serverlessAppsApmApmGcpGkeAutopilotPodsAvgSum = serverlessAppsApmApmGcpGkeAutopilotPodsAvgSum
            self.serverlessAppsApmAvgSum = serverlessAppsApmAvgSum
            self.serverlessAppsApmExclFargateApmAzureAppserviceInstancesAvgSum = serverlessAppsApmExclFargateApmAzureAppserviceInstancesAvgSum
            self.serverlessAppsApmExclFargateApmAzureAzurefunctionInstancesAvgSum = serverlessAppsApmExclFargateApmAzureAzurefunctionInstancesAvgSum
            self.serverlessAppsApmExclFargateApmAzureContainerappInstancesAvgSum = serverlessAppsApmExclFargateApmAzureContainerappInstancesAvgSum
            self.serverlessAppsApmExclFargateApmGcpCloudfunctionInstancesAvgSum = serverlessAppsApmExclFargateApmGcpCloudfunctionInstancesAvgSum
            self.serverlessAppsApmExclFargateApmGcpCloudrunInstancesAvgSum = serverlessAppsApmExclFargateApmGcpCloudrunInstancesAvgSum
            self.serverlessAppsApmExclFargateApmGcpGkeAutopilotPodsAvgSum = serverlessAppsApmExclFargateApmGcpGkeAutopilotPodsAvgSum
            self.serverlessAppsApmExclFargateAvgSum = serverlessAppsApmExclFargateAvgSum
            self.serverlessAppsAzureContainerAppInstancesAvgSum = serverlessAppsAzureContainerAppInstancesAvgSum
            self.serverlessAppsAzureCountAvgSum = serverlessAppsAzureCountAvgSum
            self.serverlessAppsAzureFunctionAppInstancesAvgSum = serverlessAppsAzureFunctionAppInstancesAvgSum
            self.serverlessAppsAzureWebAppInstancesAvgSum = serverlessAppsAzureWebAppInstancesAvgSum
            self.serverlessAppsDsmFargateTasksAvgSum = serverlessAppsDsmFargateTasksAvgSum
            self.serverlessAppsEcsAvgSum = serverlessAppsEcsAvgSum
            self.serverlessAppsEksAvgSum = serverlessAppsEksAvgSum
            self.serverlessAppsExclFargateAvgSum = serverlessAppsExclFargateAvgSum
            self.serverlessAppsExclFargateAzureContainerAppInstancesAvgSum = serverlessAppsExclFargateAzureContainerAppInstancesAvgSum
            self.serverlessAppsExclFargateAzureFunctionAppInstancesAvgSum = serverlessAppsExclFargateAzureFunctionAppInstancesAvgSum
            self.serverlessAppsExclFargateAzureWebAppInstancesAvgSum = serverlessAppsExclFargateAzureWebAppInstancesAvgSum
            self.serverlessAppsExclFargateGoogleCloudFunctionsInstancesAvgSum = serverlessAppsExclFargateGoogleCloudFunctionsInstancesAvgSum
            self.serverlessAppsExclFargateGoogleCloudRunInstancesAvgSum = serverlessAppsExclFargateGoogleCloudRunInstancesAvgSum
            self.serverlessAppsExclFargateInfraGcpGkeAutopilotPodsAvgSum = serverlessAppsExclFargateInfraGcpGkeAutopilotPodsAvgSum
            self.serverlessAppsGoogleCloudFunctionsInstancesAvgSum = serverlessAppsGoogleCloudFunctionsInstancesAvgSum
            self.serverlessAppsGoogleCloudRunInstancesAvgSum = serverlessAppsGoogleCloudRunInstancesAvgSum
            self.serverlessAppsGoogleCountAvgSum = serverlessAppsGoogleCountAvgSum
            self.serverlessAppsInfraGcpGkeAutopilotPodsAvgSum = serverlessAppsInfraGcpGkeAutopilotPodsAvgSum
            self.serverlessAppsTotalCountAvgSum = serverlessAppsTotalCountAvgSum
            self.siem12MoRetentionAggSum = siem12MoRetentionAggSum
            self.siem6MoRetentionAggSum = siem6MoRetentionAggSum
            self.siemAnalyzedLogsAddOnCountAggSum = siemAnalyzedLogsAddOnCountAggSum
            self.snmpDeviceCountAggSum = snmpDeviceCountAggSum
            self.snmpDeviceCountTop99pSum = snmpDeviceCountTop99pSum
            self.startDate = startDate
            self.syntheticsBrowserCheckCallsCountAggSum = syntheticsBrowserCheckCallsCountAggSum
            self.syntheticsCheckCallsCountAggSum = syntheticsCheckCallsCountAggSum
            self.syntheticsMobileTestRunsAggSum = syntheticsMobileTestRunsAggSum
            self.syntheticsParallelTestingMaxSlotsHwmSum = syntheticsParallelTestingMaxSlotsHwmSum
            self.traceSearchIndexedEventsCountAggSum = traceSearchIndexedEventsCountAggSum
            self.twolIngestedEventsBytesAggSum = twolIngestedEventsBytesAggSum
            self.universalServiceMonitoringHostTop99pSum = universalServiceMonitoringHostTop99pSum
            self.usage = usage
            self.vsphereHostTop99pSum = vsphereHostTop99pSum
            self.vulnManagementHostCountTop99pSum = vulnManagementHostCountTop99pSum
            self.workflowExecutionsUsageAggSum = workflowExecutionsUsageAggSum
        }
    }
}
