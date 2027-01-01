import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageSummaryDateOrg: Hashable, Sendable, JSON.Coded {
        public var accountName: String?
        public var accountPublicId: String?
        public var agentHostTop99p: Int64?
        public var aiCreditsAgentBuilderAiCreditsSum: Int64?
        public var aiCreditsBitsAssistantAiCreditsSum: Int64?
        public var aiCreditsBitsDevAiCreditsSum: Int64?
        public var aiCreditsBitsSreAiCreditsSum: Int64?
        public var aiCreditsSum: Int64?
        public var apmAzureAppServiceHostTop99p: Int64?
        public var apmDevsecopsHostTop99p: Int64?
        public var apmEnterpriseStandaloneHostsTop99p: Int64?
        public var apmFargateCountAvg: Int64?
        public var apmHostTop99p: Int64?
        public var apmProStandaloneHostsTop99p: Int64?
        public var appsecFargateCountAvg: Int64?
        public var asmServerlessSum: Int64?
        public var auditLogsLinesIndexedSum: Int64?
        public var auditTrailEnabledHwm: Int64?
        public var auditTrailEventForwardingEventsSum: Int64?
        public var avgProfiledFargateTasks: Int64?
        public var awsHostTop99p: Int64?
        public var awsLambdaFuncCount: Int64?
        public var awsLambdaInvocationsSum: Int64?
        public var azureAppServiceTop99p: Int64?
        public var billableIngestedBytesSum: Int64?
        public var bitsAiInvestigationsSum: Int64?
        public var browserRumLiteSessionCountSum: Int64?
        public var browserRumReplaySessionCountSum: Int64?
        public var browserRumUnitsSum: Int64?
        public var ccmAnthropicSpendLast: Int64?
        public var ccmAwsSpendLast: Int64?
        public var ccmAzureSpendLast: Int64?
        public var ccmConfluentSpendLast: Int64?
        public var ccmDatabricksSpendLast: Int64?
        public var ccmElasticSpendLast: Int64?
        public var ccmFastlySpendLast: Int64?
        public var ccmGcpSpendLast: Int64?
        public var ccmGithubSpendLast: Int64?
        public var ccmMongodbSpendLast: Int64?
        public var ccmOciSpendLast: Int64?
        public var ccmOpenaiSpendLast: Int64?
        public var ccmSnowflakeSpendLast: Int64?
        public var ccmSpendMonitoredEntLast: Int64?
        public var ccmSpendMonitoredProLast: Int64?
        public var ccmTwilioSpendLast: Int64?
        public var ciPipelineIndexedSpansSum: Int64?
        public var ciTestIndexedSpansSum: Int64?
        public var ciVisibilityItrCommittersHwm: Int64?
        public var ciVisibilityPipelineCommittersHwm: Int64?
        public var ciVisibilityTestCommittersHwm: Int64?
        public var cloudCostManagementAwsHostCountAvg: Int64?
        public var cloudCostManagementAzureHostCountAvg: Int64?
        public var cloudCostManagementGcpHostCountAvg: Int64?
        public var cloudCostManagementHostCountAvg: Int64?
        public var cloudCostManagementOciHostCountAvg: Int64?
        public var cloudSiemEventsSum: Int64?
        public var cloudSiemIndexedLogsSum: Int64?
        public var codeAnalysisSaCommittersHwm: Int64?
        public var codeAnalysisScaCommittersHwm: Int64?
        public var codeSecurityHostTop99p: Int64?
        public var containerAvg: Int64?
        public var containerExclAgentAvg: Int64?
        public var containerHwm: Int64?
        public var csmContainerEnterpriseComplianceCountSum: Int64?
        public var csmContainerEnterpriseCwsCountSum: Int64?
        public var csmContainerEnterpriseTotalCountSum: Int64?
        public var csmHostEnterpriseAasHostCountTop99p: Int64?
        public var csmHostEnterpriseAwsHostCountTop99p: Int64?
        public var csmHostEnterpriseAzureHostCountTop99p: Int64?
        public var csmHostEnterpriseComplianceHostCountTop99p: Int64?
        public var csmHostEnterpriseCwsHostCountTop99p: Int64?
        public var csmHostEnterpriseGcpHostCountTop99p: Int64?
        public var csmHostEnterpriseOciHostCountTop99p: Int64?
        public var csmHostEnterpriseTotalHostCountTop99p: Int64?
        public var csmHostProHostsAgentlessScannersSum: Int64?
        public var csmHostProHostsAgentlessScannersTop99p: Int64?
        public var csmHostProOciHostCountTop99p: Int64?
        public var cspmAasHostTop99p: Int64?
        public var cspmAwsHostTop99p: Int64?
        public var cspmAzureHostTop99p: Int64?
        public var cspmContainerAvg: Int64?
        public var cspmContainerHwm: Int64?
        public var cspmGcpHostTop99p: Int64?
        public var cspmHostTop99p: Int64?
        public var cspmHostsAgentlessScannersSum: Int64?
        public var cspmHostsAgentlessScannersTop99p: Int64?
        public var customHistoricalTsAvg: Int64?
        public var customLiveTsAvg: Int64?
        public var customTsAvg: Int64?
        public var cwsContainerCountAvg: Int64?
        public var cwsFargateTaskAvg: Int64?
        public var cwsHostTop99p: Int64?
        public var dataJobsMonitoringHostHrSum: Int64?
        public var dataStreamMonitoringHostCountSum: Int64?
        public var dataStreamMonitoringHostCountTop99p: Int64?
        public var dbmHostTop99pSum: Int64?
        public var dbmQueriesAvgSum: Int64?
        public var doJobsMonitoringOrchestratorsJobHoursSum: Int64?
        public var ephInfraHostAgentSum: Int64?
        public var ephInfraHostAlibabaSum: Int64?
        public var ephInfraHostAwsSum: Int64?
        public var ephInfraHostAzureSum: Int64?
        public var ephInfraHostBasicInfraBasicAgentSum: Int64?
        public var ephInfraHostBasicInfraBasicVsphereSum: Int64?
        public var ephInfraHostBasicSum: Int64?
        public var ephInfraHostEntSum: Int64?
        public var ephInfraHostGcpSum: Int64?
        public var ephInfraHostHerokuSum: Int64?
        public var ephInfraHostOnlyAasSum: Int64?
        public var ephInfraHostOnlyVsphereSum: Int64?
        public var ephInfraHostOpentelemetryApmSum: Int64?
        public var ephInfraHostOpentelemetrySum: Int64?
        public var ephInfraHostProSum: Int64?
        public var ephInfraHostProplusSum: Int64?
        public var ephInfraHostProxmoxSum: Int64?
        public var errorTrackingApmErrorEventsSum: Int64?
        public var errorTrackingErrorEventsSum: Int64?
        public var errorTrackingEventsSum: Int64?
        public var errorTrackingRumErrorEventsSum: Int64?
        public var eventManagementCorrelationCorrelatedEventsSum: Int64?
        public var eventManagementCorrelationCorrelatedRelatedEventsSum: Int64?
        public var eventManagementCorrelationSum: Int64?
        public var fargateContainerProfilerProfilingFargateAvg: Int64?
        public var fargateContainerProfilerProfilingFargateEksAvg: Int64?
        public var fargateTasksCountAvg: Int64?
        public var fargateTasksCountHwm: Int64?
        public var featureFlagsConfigRequestsSum: Int64?
        public var flexLogsComputeLargeAvg: Int64?
        public var flexLogsComputeMediumAvg: Int64?
        public var flexLogsComputeSmallAvg: Int64?
        public var flexLogsComputeXlargeAvg: Int64?
        public var flexLogsComputeXsmallAvg: Int64?
        public var flexLogsStarterAvg: Int64?
        public var flexLogsStarterStorageIndexAvg: Int64?
        public var flexLogsStarterStorageRetentionAdjustmentAvg: Int64?
        public var flexStoredLogsAvg: Int64?
        public var forwardingEventsBytesSum: Int64?
        public var gcpHostTop99p: Int64?
        public var herokuHostTop99p: Int64?
        public var id: String?
        public var incidentManagementMonthlyActiveUsersHwm: Int64?
        public var incidentManagementSeatsHwm: Int64?
        public var indexedEventsCountSum: Int64?
        public var indexedPointsSum: Int64?
        public var infraCpuAvg: Int64?
        public var infraCpuDefaultInfraHostVcpuAgentAvg: Int64?
        public var infraCpuDefaultInfraHostVcpuAgentBasicAvg: Int64?
        public var infraCpuDefaultInfraHostVcpuAgentBasicSum: Int64?
        public var infraCpuDefaultInfraHostVcpuAgentSum: Int64?
        public var infraCpuDefaultInfraHostVcpuAwsAvg: Int64?
        public var infraCpuDefaultInfraHostVcpuAwsSum: Int64?
        public var infraCpuDefaultInfraHostVcpuAzureAvg: Int64?
        public var infraCpuDefaultInfraHostVcpuAzureSum: Int64?
        public var infraCpuDefaultInfraHostVcpuGcpAvg: Int64?
        public var infraCpuDefaultInfraHostVcpuGcpSum: Int64?
        public var infraCpuDefaultInfraHostVcpuNutanixAvg: Int64?
        public var infraCpuDefaultInfraHostVcpuNutanixBasicAvg: Int64?
        public var infraCpuDefaultInfraHostVcpuNutanixBasicSum: Int64?
        public var infraCpuDefaultInfraHostVcpuNutanixSum: Int64?
        public var infraCpuDefaultInfraHostVcpuOpentelemetryAvg: Int64?
        public var infraCpuDefaultInfraHostVcpuOpentelemetrySum: Int64?
        public var infraCpuObservedInfraHostVcpuAgentAvg: Int64?
        public var infraCpuObservedInfraHostVcpuAgentSum: Int64?
        public var infraCpuObservedInfraHostVcpuAwsAvg: Int64?
        public var infraCpuObservedInfraHostVcpuAwsSum: Int64?
        public var infraCpuObservedInfraHostVcpuAzureAvg: Int64?
        public var infraCpuObservedInfraHostVcpuAzureSum: Int64?
        public var infraCpuObservedInfraHostVcpuGcpAvg: Int64?
        public var infraCpuObservedInfraHostVcpuGcpSum: Int64?
        public var infraCpuObservedInfraHostVcpuNutanixAvg: Int64?
        public var infraCpuObservedInfraHostVcpuNutanixSum: Int64?
        public var infraCpuObservedInfraHostVcpuOpentelemetryAvg: Int64?
        public var infraCpuObservedInfraHostVcpuOpentelemetrySum: Int64?
        public var infraCpuSum: Int64?
        public var infraEdgeMonitoringDevicesTop99p: Int64?
        public var infraHostBasicInfraBasicAgentTop99p: Int64?
        public var infraHostBasicInfraBasicVsphereTop99p: Int64?
        public var infraHostBasicTop99p: Int64?
        public var infraHostTop99p: Int64?
        public var infraStorageMgmtObjectsCountAvg: Int64?
        public var ingestPointsSum: Int64?
        public var ingestedEventsBytesSum: Int64?
        public var iotApmHostSum: Int64?
        public var iotApmHostTop99p: Int64?
        public var iotDeviceAggSum: Int64?
        public var iotDeviceTop99pSum: Int64?
        @Named("llm_observability_15day_retention_spans_sum")
        public var llmObservability15DayRetentionSpansSum: Int64?
        @Named("llm_observability_30day_retention_spans_sum")
        public var llmObservability30DayRetentionSpansSum: Int64?
        @Named("llm_observability_60day_retention_spans_sum")
        public var llmObservability60DayRetentionSpansSum: Int64?
        @Named("llm_observability_90day_retention_spans_sum")
        public var llmObservability90DayRetentionSpansSum: Int64?
        public var llmObservabilityMinSpendSum: Int64?
        public var llmObservabilitySum: Int64?
        public var logsArchiveSearchGbScannedSum: Int64?
        public var metricNamesSum: Int64?
        public var mobileRumLiteSessionCountSum: Int64?
        public var mobileRumSessionCountAndroidSum: Int64?
        public var mobileRumSessionCountFlutterSum: Int64?
        public var mobileRumSessionCountIosSum: Int64?
        public var mobileRumSessionCountReactnativeSum: Int64?
        public var mobileRumSessionCountRokuSum: Int64?
        public var mobileRumSessionCountSum: Int64?
        public var mobileRumUnitsSum: Int64?
        public var name: String?
        public var ndmNetflowEventsSum: Int64?
        public var netflowIndexedEventsCountSum: Int64?
        public var networkDeviceWirelessTop99p: Int64?
        public var networkPathSum: Int64?
        public var npmHostTop99p: Int64?
        public var observabilityPipelinesBytesProcessedSum: Int64?
        public var ociHostSum: Int64?
        public var ociHostTop99p: Int64?
        public var onCallSeatHwm: Int64?
        public var onlineArchiveEventsCountSum: Int64?
        public var opentelemetryApmHostTop99p: Int64?
        public var opentelemetryHostTop99p: Int64?
        public var productAnalyticsSum: Int64?
        public var profilingAasCountTop99p: Int64?
        public var profilingHostTop99p: Int64?
        public var proxmoxHostSum: Int64?
        public var proxmoxHostTop99p: Int64?
        public var publicId: String?
        public var publishedAppHwm: Int64?
        public var region: String?
        public var rumBrowserAndMobileSessionCount: Int64?
        public var rumBrowserLegacySessionCountSum: Int64?
        public var rumBrowserLiteSessionCountSum: Int64?
        public var rumBrowserReplaySessionCountSum: Int64?
        public var rumIndexedSessionsSum: Int64?
        public var rumIngestedSessionsSum: Int64?
        public var rumLiteSessionCountSum: Int64?
        public var rumMobileLegacySessionCountAndroidSum: Int64?
        public var rumMobileLegacySessionCountFlutterSum: Int64?
        public var rumMobileLegacySessionCountIosSum: Int64?
        public var rumMobileLegacySessionCountReactnativeSum: Int64?
        public var rumMobileLegacySessionCountRokuSum: Int64?
        public var rumMobileLiteSessionCountAndroidSum: Int64?
        public var rumMobileLiteSessionCountFlutterSum: Int64?
        public var rumMobileLiteSessionCountIosSum: Int64?
        public var rumMobileLiteSessionCountKotlinmultiplatformSum: Int64?
        public var rumMobileLiteSessionCountReactnativeSum: Int64?
        public var rumMobileLiteSessionCountRokuSum: Int64?
        public var rumMobileLiteSessionCountUnitySum: Int64?
        public var rumMobileReplaySessionCountAndroidSum: Int64?
        public var rumMobileReplaySessionCountIosSum: Int64?
        public var rumMobileReplaySessionCountKotlinmultiplatformSum: Int64?
        public var rumMobileReplaySessionCountReactnativeSum: Int64?
        public var rumReplaySessionCountSum: Int64?
        public var rumSessionCountSum: Int64?
        public var rumSessionReplayAddOnSum: Int64?
        public var rumTotalSessionCountSum: Int64?
        public var rumUnitsSum: Int64?
        public var scaFargateCountAvg: Int64?
        public var scaFargateCountHwm: Int64?
        public var sdsApmScannedBytesSum: Int64?
        public var sdsEventsScannedBytesSum: Int64?
        public var sdsLogsScannedBytesSum: Int64?
        public var sdsRumScannedBytesSum: Int64?
        public var sdsTotalScannedBytesSum: Int64?
        public var serverlessAppsApmApmAzureAppserviceInstancesAvg: Int64?
        public var serverlessAppsApmApmAzureAzurefunctionInstancesAvg: Int64?
        public var serverlessAppsApmApmAzureContainerappInstancesAvg: Int64?
        public var serverlessAppsApmApmFargateEcsTasksAvg: Int64?
        public var serverlessAppsApmApmGcpCloudfunctionInstancesAvg: Int64?
        public var serverlessAppsApmApmGcpCloudrunInstancesAvg: Int64?
        public var serverlessAppsApmApmGcpGkeAutopilotPodsAvg: Int64?
        public var serverlessAppsApmAvg: Int64?
        public var serverlessAppsApmExclFargateApmAzureAppserviceInstancesAvg: Int64?
        public var serverlessAppsApmExclFargateApmAzureAzurefunctionInstancesAvg: Int64?
        public var serverlessAppsApmExclFargateApmAzureContainerappInstancesAvg: Int64?
        public var serverlessAppsApmExclFargateApmGcpCloudfunctionInstancesAvg: Int64?
        public var serverlessAppsApmExclFargateApmGcpCloudrunInstancesAvg: Int64?
        public var serverlessAppsApmExclFargateApmGcpGkeAutopilotPodsAvg: Int64?
        public var serverlessAppsApmExclFargateAvg: Int64?
        public var serverlessAppsAzureContainerAppInstancesAvg: Int64?
        public var serverlessAppsAzureCountAvg: Int64?
        public var serverlessAppsAzureFunctionAppInstancesAvg: Int64?
        public var serverlessAppsAzureWebAppInstancesAvg: Int64?
        public var serverlessAppsDsmFargateTasksAvg: Int64?
        public var serverlessAppsEcsAvg: Int64?
        public var serverlessAppsEksAvg: Int64?
        public var serverlessAppsExclFargateAvg: Int64?
        public var serverlessAppsExclFargateAzureContainerAppInstancesAvg: Int64?
        public var serverlessAppsExclFargateAzureFunctionAppInstancesAvg: Int64?
        public var serverlessAppsExclFargateAzureWebAppInstancesAvg: Int64?
        public var serverlessAppsExclFargateGoogleCloudFunctionsInstancesAvg: Int64?
        public var serverlessAppsExclFargateGoogleCloudRunInstancesAvg: Int64?
        public var serverlessAppsExclFargateInfraGcpGkeAutopilotPodsAvg: Int64?
        public var serverlessAppsGoogleCloudFunctionsInstancesAvg: Int64?
        public var serverlessAppsGoogleCloudRunInstancesAvg: Int64?
        public var serverlessAppsGoogleCountAvg: Int64?
        public var serverlessAppsInfraGcpGkeAutopilotPodsAvg: Int64?
        public var serverlessAppsTotalCountAvg: Int64?
        @Named("siem_12mo_retention_sum")
        public var siem12MoRetentionSum: Int64?
        @Named("siem_6mo_retention_sum")
        public var siem6MoRetentionSum: Int64?
        public var siemAnalyzedLogsAddOnCountSum: Int64?
        public var snmpDeviceCountSum: Int64?
        public var snmpDeviceCountTop99p: Int64?
        public var syntheticsBrowserCheckCallsCountSum: Int64?
        public var syntheticsCheckCallsCountSum: Int64?
        public var syntheticsMobileTestRunsSum: Int64?
        public var syntheticsParallelTestingMaxSlotsHwm: Int64?
        public var traceSearchIndexedEventsCountSum: Int64?
        public var twolIngestedEventsBytesSum: Int64?
        public var universalServiceMonitoringHostTop99p: Int64?
        public var vsphereHostTop99p: Int64?
        public var vulnManagementHostCountTop99p: Int64?
        public var workflowExecutionsUsageSum: Int64?

        @inline(never)
        public init(
            accountName: String? = nil,
            accountPublicId: String? = nil,
            agentHostTop99p: Int64? = nil,
            aiCreditsAgentBuilderAiCreditsSum: Int64? = nil,
            aiCreditsBitsAssistantAiCreditsSum: Int64? = nil,
            aiCreditsBitsDevAiCreditsSum: Int64? = nil,
            aiCreditsBitsSreAiCreditsSum: Int64? = nil,
            aiCreditsSum: Int64? = nil,
            apmAzureAppServiceHostTop99p: Int64? = nil,
            apmDevsecopsHostTop99p: Int64? = nil,
            apmEnterpriseStandaloneHostsTop99p: Int64? = nil,
            apmFargateCountAvg: Int64? = nil,
            apmHostTop99p: Int64? = nil,
            apmProStandaloneHostsTop99p: Int64? = nil,
            appsecFargateCountAvg: Int64? = nil,
            asmServerlessSum: Int64? = nil,
            auditLogsLinesIndexedSum: Int64? = nil,
            auditTrailEnabledHwm: Int64? = nil,
            auditTrailEventForwardingEventsSum: Int64? = nil,
            avgProfiledFargateTasks: Int64? = nil,
            awsHostTop99p: Int64? = nil,
            awsLambdaFuncCount: Int64? = nil,
            awsLambdaInvocationsSum: Int64? = nil,
            azureAppServiceTop99p: Int64? = nil,
            billableIngestedBytesSum: Int64? = nil,
            bitsAiInvestigationsSum: Int64? = nil,
            browserRumLiteSessionCountSum: Int64? = nil,
            browserRumReplaySessionCountSum: Int64? = nil,
            browserRumUnitsSum: Int64? = nil,
            ccmAnthropicSpendLast: Int64? = nil,
            ccmAwsSpendLast: Int64? = nil,
            ccmAzureSpendLast: Int64? = nil,
            ccmConfluentSpendLast: Int64? = nil,
            ccmDatabricksSpendLast: Int64? = nil,
            ccmElasticSpendLast: Int64? = nil,
            ccmFastlySpendLast: Int64? = nil,
            ccmGcpSpendLast: Int64? = nil,
            ccmGithubSpendLast: Int64? = nil,
            ccmMongodbSpendLast: Int64? = nil,
            ccmOciSpendLast: Int64? = nil,
            ccmOpenaiSpendLast: Int64? = nil,
            ccmSnowflakeSpendLast: Int64? = nil,
            ccmSpendMonitoredEntLast: Int64? = nil,
            ccmSpendMonitoredProLast: Int64? = nil,
            ccmTwilioSpendLast: Int64? = nil,
            ciPipelineIndexedSpansSum: Int64? = nil,
            ciTestIndexedSpansSum: Int64? = nil,
            ciVisibilityItrCommittersHwm: Int64? = nil,
            ciVisibilityPipelineCommittersHwm: Int64? = nil,
            ciVisibilityTestCommittersHwm: Int64? = nil,
            cloudCostManagementAwsHostCountAvg: Int64? = nil,
            cloudCostManagementAzureHostCountAvg: Int64? = nil,
            cloudCostManagementGcpHostCountAvg: Int64? = nil,
            cloudCostManagementHostCountAvg: Int64? = nil,
            cloudCostManagementOciHostCountAvg: Int64? = nil,
            cloudSiemEventsSum: Int64? = nil,
            cloudSiemIndexedLogsSum: Int64? = nil,
            codeAnalysisSaCommittersHwm: Int64? = nil,
            codeAnalysisScaCommittersHwm: Int64? = nil,
            codeSecurityHostTop99p: Int64? = nil,
            containerAvg: Int64? = nil,
            containerExclAgentAvg: Int64? = nil,
            containerHwm: Int64? = nil,
            csmContainerEnterpriseComplianceCountSum: Int64? = nil,
            csmContainerEnterpriseCwsCountSum: Int64? = nil,
            csmContainerEnterpriseTotalCountSum: Int64? = nil,
            csmHostEnterpriseAasHostCountTop99p: Int64? = nil,
            csmHostEnterpriseAwsHostCountTop99p: Int64? = nil,
            csmHostEnterpriseAzureHostCountTop99p: Int64? = nil,
            csmHostEnterpriseComplianceHostCountTop99p: Int64? = nil,
            csmHostEnterpriseCwsHostCountTop99p: Int64? = nil,
            csmHostEnterpriseGcpHostCountTop99p: Int64? = nil,
            csmHostEnterpriseOciHostCountTop99p: Int64? = nil,
            csmHostEnterpriseTotalHostCountTop99p: Int64? = nil,
            csmHostProHostsAgentlessScannersSum: Int64? = nil,
            csmHostProHostsAgentlessScannersTop99p: Int64? = nil,
            csmHostProOciHostCountTop99p: Int64? = nil,
            cspmAasHostTop99p: Int64? = nil,
            cspmAwsHostTop99p: Int64? = nil,
            cspmAzureHostTop99p: Int64? = nil,
            cspmContainerAvg: Int64? = nil,
            cspmContainerHwm: Int64? = nil,
            cspmGcpHostTop99p: Int64? = nil,
            cspmHostTop99p: Int64? = nil,
            cspmHostsAgentlessScannersSum: Int64? = nil,
            cspmHostsAgentlessScannersTop99p: Int64? = nil,
            customHistoricalTsAvg: Int64? = nil,
            customLiveTsAvg: Int64? = nil,
            customTsAvg: Int64? = nil,
            cwsContainerCountAvg: Int64? = nil,
            cwsFargateTaskAvg: Int64? = nil,
            cwsHostTop99p: Int64? = nil,
            dataJobsMonitoringHostHrSum: Int64? = nil,
            dataStreamMonitoringHostCountSum: Int64? = nil,
            dataStreamMonitoringHostCountTop99p: Int64? = nil,
            dbmHostTop99pSum: Int64? = nil,
            dbmQueriesAvgSum: Int64? = nil,
            doJobsMonitoringOrchestratorsJobHoursSum: Int64? = nil,
            ephInfraHostAgentSum: Int64? = nil,
            ephInfraHostAlibabaSum: Int64? = nil,
            ephInfraHostAwsSum: Int64? = nil,
            ephInfraHostAzureSum: Int64? = nil,
            ephInfraHostBasicInfraBasicAgentSum: Int64? = nil,
            ephInfraHostBasicInfraBasicVsphereSum: Int64? = nil,
            ephInfraHostBasicSum: Int64? = nil,
            ephInfraHostEntSum: Int64? = nil,
            ephInfraHostGcpSum: Int64? = nil,
            ephInfraHostHerokuSum: Int64? = nil,
            ephInfraHostOnlyAasSum: Int64? = nil,
            ephInfraHostOnlyVsphereSum: Int64? = nil,
            ephInfraHostOpentelemetryApmSum: Int64? = nil,
            ephInfraHostOpentelemetrySum: Int64? = nil,
            ephInfraHostProSum: Int64? = nil,
            ephInfraHostProplusSum: Int64? = nil,
            ephInfraHostProxmoxSum: Int64? = nil,
            errorTrackingApmErrorEventsSum: Int64? = nil,
            errorTrackingErrorEventsSum: Int64? = nil,
            errorTrackingEventsSum: Int64? = nil,
            errorTrackingRumErrorEventsSum: Int64? = nil,
            eventManagementCorrelationCorrelatedEventsSum: Int64? = nil,
            eventManagementCorrelationCorrelatedRelatedEventsSum: Int64? = nil,
            eventManagementCorrelationSum: Int64? = nil,
            fargateContainerProfilerProfilingFargateAvg: Int64? = nil,
            fargateContainerProfilerProfilingFargateEksAvg: Int64? = nil,
            fargateTasksCountAvg: Int64? = nil,
            fargateTasksCountHwm: Int64? = nil,
            featureFlagsConfigRequestsSum: Int64? = nil,
            flexLogsComputeLargeAvg: Int64? = nil,
            flexLogsComputeMediumAvg: Int64? = nil,
            flexLogsComputeSmallAvg: Int64? = nil,
            flexLogsComputeXlargeAvg: Int64? = nil,
            flexLogsComputeXsmallAvg: Int64? = nil,
            flexLogsStarterAvg: Int64? = nil,
            flexLogsStarterStorageIndexAvg: Int64? = nil,
            flexLogsStarterStorageRetentionAdjustmentAvg: Int64? = nil,
            flexStoredLogsAvg: Int64? = nil,
            forwardingEventsBytesSum: Int64? = nil,
            gcpHostTop99p: Int64? = nil,
            herokuHostTop99p: Int64? = nil,
            id: String? = nil,
            incidentManagementMonthlyActiveUsersHwm: Int64? = nil,
            incidentManagementSeatsHwm: Int64? = nil,
            indexedEventsCountSum: Int64? = nil,
            indexedPointsSum: Int64? = nil,
            infraCpuAvg: Int64? = nil,
            infraCpuDefaultInfraHostVcpuAgentAvg: Int64? = nil,
            infraCpuDefaultInfraHostVcpuAgentBasicAvg: Int64? = nil,
            infraCpuDefaultInfraHostVcpuAgentBasicSum: Int64? = nil,
            infraCpuDefaultInfraHostVcpuAgentSum: Int64? = nil,
            infraCpuDefaultInfraHostVcpuAwsAvg: Int64? = nil,
            infraCpuDefaultInfraHostVcpuAwsSum: Int64? = nil,
            infraCpuDefaultInfraHostVcpuAzureAvg: Int64? = nil,
            infraCpuDefaultInfraHostVcpuAzureSum: Int64? = nil,
            infraCpuDefaultInfraHostVcpuGcpAvg: Int64? = nil,
            infraCpuDefaultInfraHostVcpuGcpSum: Int64? = nil,
            infraCpuDefaultInfraHostVcpuNutanixAvg: Int64? = nil,
            infraCpuDefaultInfraHostVcpuNutanixBasicAvg: Int64? = nil,
            infraCpuDefaultInfraHostVcpuNutanixBasicSum: Int64? = nil,
            infraCpuDefaultInfraHostVcpuNutanixSum: Int64? = nil,
            infraCpuDefaultInfraHostVcpuOpentelemetryAvg: Int64? = nil,
            infraCpuDefaultInfraHostVcpuOpentelemetrySum: Int64? = nil,
            infraCpuObservedInfraHostVcpuAgentAvg: Int64? = nil,
            infraCpuObservedInfraHostVcpuAgentSum: Int64? = nil,
            infraCpuObservedInfraHostVcpuAwsAvg: Int64? = nil,
            infraCpuObservedInfraHostVcpuAwsSum: Int64? = nil,
            infraCpuObservedInfraHostVcpuAzureAvg: Int64? = nil,
            infraCpuObservedInfraHostVcpuAzureSum: Int64? = nil,
            infraCpuObservedInfraHostVcpuGcpAvg: Int64? = nil,
            infraCpuObservedInfraHostVcpuGcpSum: Int64? = nil,
            infraCpuObservedInfraHostVcpuNutanixAvg: Int64? = nil,
            infraCpuObservedInfraHostVcpuNutanixSum: Int64? = nil,
            infraCpuObservedInfraHostVcpuOpentelemetryAvg: Int64? = nil,
            infraCpuObservedInfraHostVcpuOpentelemetrySum: Int64? = nil,
            infraCpuSum: Int64? = nil,
            infraEdgeMonitoringDevicesTop99p: Int64? = nil,
            infraHostBasicInfraBasicAgentTop99p: Int64? = nil,
            infraHostBasicInfraBasicVsphereTop99p: Int64? = nil,
            infraHostBasicTop99p: Int64? = nil,
            infraHostTop99p: Int64? = nil,
            infraStorageMgmtObjectsCountAvg: Int64? = nil,
            ingestPointsSum: Int64? = nil,
            ingestedEventsBytesSum: Int64? = nil,
            iotApmHostSum: Int64? = nil,
            iotApmHostTop99p: Int64? = nil,
            iotDeviceAggSum: Int64? = nil,
            iotDeviceTop99pSum: Int64? = nil,
            llmObservability15DayRetentionSpansSum: Int64? = nil,
            llmObservability30DayRetentionSpansSum: Int64? = nil,
            llmObservability60DayRetentionSpansSum: Int64? = nil,
            llmObservability90DayRetentionSpansSum: Int64? = nil,
            llmObservabilityMinSpendSum: Int64? = nil,
            llmObservabilitySum: Int64? = nil,
            logsArchiveSearchGbScannedSum: Int64? = nil,
            metricNamesSum: Int64? = nil,
            mobileRumLiteSessionCountSum: Int64? = nil,
            mobileRumSessionCountAndroidSum: Int64? = nil,
            mobileRumSessionCountFlutterSum: Int64? = nil,
            mobileRumSessionCountIosSum: Int64? = nil,
            mobileRumSessionCountReactnativeSum: Int64? = nil,
            mobileRumSessionCountRokuSum: Int64? = nil,
            mobileRumSessionCountSum: Int64? = nil,
            mobileRumUnitsSum: Int64? = nil,
            name: String? = nil,
            ndmNetflowEventsSum: Int64? = nil,
            netflowIndexedEventsCountSum: Int64? = nil,
            networkDeviceWirelessTop99p: Int64? = nil,
            networkPathSum: Int64? = nil,
            npmHostTop99p: Int64? = nil,
            observabilityPipelinesBytesProcessedSum: Int64? = nil,
            ociHostSum: Int64? = nil,
            ociHostTop99p: Int64? = nil,
            onCallSeatHwm: Int64? = nil,
            onlineArchiveEventsCountSum: Int64? = nil,
            opentelemetryApmHostTop99p: Int64? = nil,
            opentelemetryHostTop99p: Int64? = nil,
            productAnalyticsSum: Int64? = nil,
            profilingAasCountTop99p: Int64? = nil,
            profilingHostTop99p: Int64? = nil,
            proxmoxHostSum: Int64? = nil,
            proxmoxHostTop99p: Int64? = nil,
            publicId: String? = nil,
            publishedAppHwm: Int64? = nil,
            region: String? = nil,
            rumBrowserAndMobileSessionCount: Int64? = nil,
            rumBrowserLegacySessionCountSum: Int64? = nil,
            rumBrowserLiteSessionCountSum: Int64? = nil,
            rumBrowserReplaySessionCountSum: Int64? = nil,
            rumIndexedSessionsSum: Int64? = nil,
            rumIngestedSessionsSum: Int64? = nil,
            rumLiteSessionCountSum: Int64? = nil,
            rumMobileLegacySessionCountAndroidSum: Int64? = nil,
            rumMobileLegacySessionCountFlutterSum: Int64? = nil,
            rumMobileLegacySessionCountIosSum: Int64? = nil,
            rumMobileLegacySessionCountReactnativeSum: Int64? = nil,
            rumMobileLegacySessionCountRokuSum: Int64? = nil,
            rumMobileLiteSessionCountAndroidSum: Int64? = nil,
            rumMobileLiteSessionCountFlutterSum: Int64? = nil,
            rumMobileLiteSessionCountIosSum: Int64? = nil,
            rumMobileLiteSessionCountKotlinmultiplatformSum: Int64? = nil,
            rumMobileLiteSessionCountReactnativeSum: Int64? = nil,
            rumMobileLiteSessionCountRokuSum: Int64? = nil,
            rumMobileLiteSessionCountUnitySum: Int64? = nil,
            rumMobileReplaySessionCountAndroidSum: Int64? = nil,
            rumMobileReplaySessionCountIosSum: Int64? = nil,
            rumMobileReplaySessionCountKotlinmultiplatformSum: Int64? = nil,
            rumMobileReplaySessionCountReactnativeSum: Int64? = nil,
            rumReplaySessionCountSum: Int64? = nil,
            rumSessionCountSum: Int64? = nil,
            rumSessionReplayAddOnSum: Int64? = nil,
            rumTotalSessionCountSum: Int64? = nil,
            rumUnitsSum: Int64? = nil,
            scaFargateCountAvg: Int64? = nil,
            scaFargateCountHwm: Int64? = nil,
            sdsApmScannedBytesSum: Int64? = nil,
            sdsEventsScannedBytesSum: Int64? = nil,
            sdsLogsScannedBytesSum: Int64? = nil,
            sdsRumScannedBytesSum: Int64? = nil,
            sdsTotalScannedBytesSum: Int64? = nil,
            serverlessAppsApmApmAzureAppserviceInstancesAvg: Int64? = nil,
            serverlessAppsApmApmAzureAzurefunctionInstancesAvg: Int64? = nil,
            serverlessAppsApmApmAzureContainerappInstancesAvg: Int64? = nil,
            serverlessAppsApmApmFargateEcsTasksAvg: Int64? = nil,
            serverlessAppsApmApmGcpCloudfunctionInstancesAvg: Int64? = nil,
            serverlessAppsApmApmGcpCloudrunInstancesAvg: Int64? = nil,
            serverlessAppsApmApmGcpGkeAutopilotPodsAvg: Int64? = nil,
            serverlessAppsApmAvg: Int64? = nil,
            serverlessAppsApmExclFargateApmAzureAppserviceInstancesAvg: Int64? = nil,
            serverlessAppsApmExclFargateApmAzureAzurefunctionInstancesAvg: Int64? = nil,
            serverlessAppsApmExclFargateApmAzureContainerappInstancesAvg: Int64? = nil,
            serverlessAppsApmExclFargateApmGcpCloudfunctionInstancesAvg: Int64? = nil,
            serverlessAppsApmExclFargateApmGcpCloudrunInstancesAvg: Int64? = nil,
            serverlessAppsApmExclFargateApmGcpGkeAutopilotPodsAvg: Int64? = nil,
            serverlessAppsApmExclFargateAvg: Int64? = nil,
            serverlessAppsAzureContainerAppInstancesAvg: Int64? = nil,
            serverlessAppsAzureCountAvg: Int64? = nil,
            serverlessAppsAzureFunctionAppInstancesAvg: Int64? = nil,
            serverlessAppsAzureWebAppInstancesAvg: Int64? = nil,
            serverlessAppsDsmFargateTasksAvg: Int64? = nil,
            serverlessAppsEcsAvg: Int64? = nil,
            serverlessAppsEksAvg: Int64? = nil,
            serverlessAppsExclFargateAvg: Int64? = nil,
            serverlessAppsExclFargateAzureContainerAppInstancesAvg: Int64? = nil,
            serverlessAppsExclFargateAzureFunctionAppInstancesAvg: Int64? = nil,
            serverlessAppsExclFargateAzureWebAppInstancesAvg: Int64? = nil,
            serverlessAppsExclFargateGoogleCloudFunctionsInstancesAvg: Int64? = nil,
            serverlessAppsExclFargateGoogleCloudRunInstancesAvg: Int64? = nil,
            serverlessAppsExclFargateInfraGcpGkeAutopilotPodsAvg: Int64? = nil,
            serverlessAppsGoogleCloudFunctionsInstancesAvg: Int64? = nil,
            serverlessAppsGoogleCloudRunInstancesAvg: Int64? = nil,
            serverlessAppsGoogleCountAvg: Int64? = nil,
            serverlessAppsInfraGcpGkeAutopilotPodsAvg: Int64? = nil,
            serverlessAppsTotalCountAvg: Int64? = nil,
            siem12MoRetentionSum: Int64? = nil,
            siem6MoRetentionSum: Int64? = nil,
            siemAnalyzedLogsAddOnCountSum: Int64? = nil,
            snmpDeviceCountSum: Int64? = nil,
            snmpDeviceCountTop99p: Int64? = nil,
            syntheticsBrowserCheckCallsCountSum: Int64? = nil,
            syntheticsCheckCallsCountSum: Int64? = nil,
            syntheticsMobileTestRunsSum: Int64? = nil,
            syntheticsParallelTestingMaxSlotsHwm: Int64? = nil,
            traceSearchIndexedEventsCountSum: Int64? = nil,
            twolIngestedEventsBytesSum: Int64? = nil,
            universalServiceMonitoringHostTop99p: Int64? = nil,
            vsphereHostTop99p: Int64? = nil,
            vulnManagementHostCountTop99p: Int64? = nil,
            workflowExecutionsUsageSum: Int64? = nil
        ) {
            self.accountName = accountName
            self.accountPublicId = accountPublicId
            self.agentHostTop99p = agentHostTop99p
            self.aiCreditsAgentBuilderAiCreditsSum = aiCreditsAgentBuilderAiCreditsSum
            self.aiCreditsBitsAssistantAiCreditsSum = aiCreditsBitsAssistantAiCreditsSum
            self.aiCreditsBitsDevAiCreditsSum = aiCreditsBitsDevAiCreditsSum
            self.aiCreditsBitsSreAiCreditsSum = aiCreditsBitsSreAiCreditsSum
            self.aiCreditsSum = aiCreditsSum
            self.apmAzureAppServiceHostTop99p = apmAzureAppServiceHostTop99p
            self.apmDevsecopsHostTop99p = apmDevsecopsHostTop99p
            self.apmEnterpriseStandaloneHostsTop99p = apmEnterpriseStandaloneHostsTop99p
            self.apmFargateCountAvg = apmFargateCountAvg
            self.apmHostTop99p = apmHostTop99p
            self.apmProStandaloneHostsTop99p = apmProStandaloneHostsTop99p
            self.appsecFargateCountAvg = appsecFargateCountAvg
            self.asmServerlessSum = asmServerlessSum
            self.auditLogsLinesIndexedSum = auditLogsLinesIndexedSum
            self.auditTrailEnabledHwm = auditTrailEnabledHwm
            self.auditTrailEventForwardingEventsSum = auditTrailEventForwardingEventsSum
            self.avgProfiledFargateTasks = avgProfiledFargateTasks
            self.awsHostTop99p = awsHostTop99p
            self.awsLambdaFuncCount = awsLambdaFuncCount
            self.awsLambdaInvocationsSum = awsLambdaInvocationsSum
            self.azureAppServiceTop99p = azureAppServiceTop99p
            self.billableIngestedBytesSum = billableIngestedBytesSum
            self.bitsAiInvestigationsSum = bitsAiInvestigationsSum
            self.browserRumLiteSessionCountSum = browserRumLiteSessionCountSum
            self.browserRumReplaySessionCountSum = browserRumReplaySessionCountSum
            self.browserRumUnitsSum = browserRumUnitsSum
            self.ccmAnthropicSpendLast = ccmAnthropicSpendLast
            self.ccmAwsSpendLast = ccmAwsSpendLast
            self.ccmAzureSpendLast = ccmAzureSpendLast
            self.ccmConfluentSpendLast = ccmConfluentSpendLast
            self.ccmDatabricksSpendLast = ccmDatabricksSpendLast
            self.ccmElasticSpendLast = ccmElasticSpendLast
            self.ccmFastlySpendLast = ccmFastlySpendLast
            self.ccmGcpSpendLast = ccmGcpSpendLast
            self.ccmGithubSpendLast = ccmGithubSpendLast
            self.ccmMongodbSpendLast = ccmMongodbSpendLast
            self.ccmOciSpendLast = ccmOciSpendLast
            self.ccmOpenaiSpendLast = ccmOpenaiSpendLast
            self.ccmSnowflakeSpendLast = ccmSnowflakeSpendLast
            self.ccmSpendMonitoredEntLast = ccmSpendMonitoredEntLast
            self.ccmSpendMonitoredProLast = ccmSpendMonitoredProLast
            self.ccmTwilioSpendLast = ccmTwilioSpendLast
            self.ciPipelineIndexedSpansSum = ciPipelineIndexedSpansSum
            self.ciTestIndexedSpansSum = ciTestIndexedSpansSum
            self.ciVisibilityItrCommittersHwm = ciVisibilityItrCommittersHwm
            self.ciVisibilityPipelineCommittersHwm = ciVisibilityPipelineCommittersHwm
            self.ciVisibilityTestCommittersHwm = ciVisibilityTestCommittersHwm
            self.cloudCostManagementAwsHostCountAvg = cloudCostManagementAwsHostCountAvg
            self.cloudCostManagementAzureHostCountAvg = cloudCostManagementAzureHostCountAvg
            self.cloudCostManagementGcpHostCountAvg = cloudCostManagementGcpHostCountAvg
            self.cloudCostManagementHostCountAvg = cloudCostManagementHostCountAvg
            self.cloudCostManagementOciHostCountAvg = cloudCostManagementOciHostCountAvg
            self.cloudSiemEventsSum = cloudSiemEventsSum
            self.cloudSiemIndexedLogsSum = cloudSiemIndexedLogsSum
            self.codeAnalysisSaCommittersHwm = codeAnalysisSaCommittersHwm
            self.codeAnalysisScaCommittersHwm = codeAnalysisScaCommittersHwm
            self.codeSecurityHostTop99p = codeSecurityHostTop99p
            self.containerAvg = containerAvg
            self.containerExclAgentAvg = containerExclAgentAvg
            self.containerHwm = containerHwm
            self.csmContainerEnterpriseComplianceCountSum = csmContainerEnterpriseComplianceCountSum
            self.csmContainerEnterpriseCwsCountSum = csmContainerEnterpriseCwsCountSum
            self.csmContainerEnterpriseTotalCountSum = csmContainerEnterpriseTotalCountSum
            self.csmHostEnterpriseAasHostCountTop99p = csmHostEnterpriseAasHostCountTop99p
            self.csmHostEnterpriseAwsHostCountTop99p = csmHostEnterpriseAwsHostCountTop99p
            self.csmHostEnterpriseAzureHostCountTop99p = csmHostEnterpriseAzureHostCountTop99p
            self.csmHostEnterpriseComplianceHostCountTop99p = csmHostEnterpriseComplianceHostCountTop99p
            self.csmHostEnterpriseCwsHostCountTop99p = csmHostEnterpriseCwsHostCountTop99p
            self.csmHostEnterpriseGcpHostCountTop99p = csmHostEnterpriseGcpHostCountTop99p
            self.csmHostEnterpriseOciHostCountTop99p = csmHostEnterpriseOciHostCountTop99p
            self.csmHostEnterpriseTotalHostCountTop99p = csmHostEnterpriseTotalHostCountTop99p
            self.csmHostProHostsAgentlessScannersSum = csmHostProHostsAgentlessScannersSum
            self.csmHostProHostsAgentlessScannersTop99p = csmHostProHostsAgentlessScannersTop99p
            self.csmHostProOciHostCountTop99p = csmHostProOciHostCountTop99p
            self.cspmAasHostTop99p = cspmAasHostTop99p
            self.cspmAwsHostTop99p = cspmAwsHostTop99p
            self.cspmAzureHostTop99p = cspmAzureHostTop99p
            self.cspmContainerAvg = cspmContainerAvg
            self.cspmContainerHwm = cspmContainerHwm
            self.cspmGcpHostTop99p = cspmGcpHostTop99p
            self.cspmHostTop99p = cspmHostTop99p
            self.cspmHostsAgentlessScannersSum = cspmHostsAgentlessScannersSum
            self.cspmHostsAgentlessScannersTop99p = cspmHostsAgentlessScannersTop99p
            self.customHistoricalTsAvg = customHistoricalTsAvg
            self.customLiveTsAvg = customLiveTsAvg
            self.customTsAvg = customTsAvg
            self.cwsContainerCountAvg = cwsContainerCountAvg
            self.cwsFargateTaskAvg = cwsFargateTaskAvg
            self.cwsHostTop99p = cwsHostTop99p
            self.dataJobsMonitoringHostHrSum = dataJobsMonitoringHostHrSum
            self.dataStreamMonitoringHostCountSum = dataStreamMonitoringHostCountSum
            self.dataStreamMonitoringHostCountTop99p = dataStreamMonitoringHostCountTop99p
            self.dbmHostTop99pSum = dbmHostTop99pSum
            self.dbmQueriesAvgSum = dbmQueriesAvgSum
            self.doJobsMonitoringOrchestratorsJobHoursSum = doJobsMonitoringOrchestratorsJobHoursSum
            self.ephInfraHostAgentSum = ephInfraHostAgentSum
            self.ephInfraHostAlibabaSum = ephInfraHostAlibabaSum
            self.ephInfraHostAwsSum = ephInfraHostAwsSum
            self.ephInfraHostAzureSum = ephInfraHostAzureSum
            self.ephInfraHostBasicInfraBasicAgentSum = ephInfraHostBasicInfraBasicAgentSum
            self.ephInfraHostBasicInfraBasicVsphereSum = ephInfraHostBasicInfraBasicVsphereSum
            self.ephInfraHostBasicSum = ephInfraHostBasicSum
            self.ephInfraHostEntSum = ephInfraHostEntSum
            self.ephInfraHostGcpSum = ephInfraHostGcpSum
            self.ephInfraHostHerokuSum = ephInfraHostHerokuSum
            self.ephInfraHostOnlyAasSum = ephInfraHostOnlyAasSum
            self.ephInfraHostOnlyVsphereSum = ephInfraHostOnlyVsphereSum
            self.ephInfraHostOpentelemetryApmSum = ephInfraHostOpentelemetryApmSum
            self.ephInfraHostOpentelemetrySum = ephInfraHostOpentelemetrySum
            self.ephInfraHostProSum = ephInfraHostProSum
            self.ephInfraHostProplusSum = ephInfraHostProplusSum
            self.ephInfraHostProxmoxSum = ephInfraHostProxmoxSum
            self.errorTrackingApmErrorEventsSum = errorTrackingApmErrorEventsSum
            self.errorTrackingErrorEventsSum = errorTrackingErrorEventsSum
            self.errorTrackingEventsSum = errorTrackingEventsSum
            self.errorTrackingRumErrorEventsSum = errorTrackingRumErrorEventsSum
            self.eventManagementCorrelationCorrelatedEventsSum = eventManagementCorrelationCorrelatedEventsSum
            self.eventManagementCorrelationCorrelatedRelatedEventsSum = eventManagementCorrelationCorrelatedRelatedEventsSum
            self.eventManagementCorrelationSum = eventManagementCorrelationSum
            self.fargateContainerProfilerProfilingFargateAvg = fargateContainerProfilerProfilingFargateAvg
            self.fargateContainerProfilerProfilingFargateEksAvg = fargateContainerProfilerProfilingFargateEksAvg
            self.fargateTasksCountAvg = fargateTasksCountAvg
            self.fargateTasksCountHwm = fargateTasksCountHwm
            self.featureFlagsConfigRequestsSum = featureFlagsConfigRequestsSum
            self.flexLogsComputeLargeAvg = flexLogsComputeLargeAvg
            self.flexLogsComputeMediumAvg = flexLogsComputeMediumAvg
            self.flexLogsComputeSmallAvg = flexLogsComputeSmallAvg
            self.flexLogsComputeXlargeAvg = flexLogsComputeXlargeAvg
            self.flexLogsComputeXsmallAvg = flexLogsComputeXsmallAvg
            self.flexLogsStarterAvg = flexLogsStarterAvg
            self.flexLogsStarterStorageIndexAvg = flexLogsStarterStorageIndexAvg
            self.flexLogsStarterStorageRetentionAdjustmentAvg = flexLogsStarterStorageRetentionAdjustmentAvg
            self.flexStoredLogsAvg = flexStoredLogsAvg
            self.forwardingEventsBytesSum = forwardingEventsBytesSum
            self.gcpHostTop99p = gcpHostTop99p
            self.herokuHostTop99p = herokuHostTop99p
            self.id = id
            self.incidentManagementMonthlyActiveUsersHwm = incidentManagementMonthlyActiveUsersHwm
            self.incidentManagementSeatsHwm = incidentManagementSeatsHwm
            self.indexedEventsCountSum = indexedEventsCountSum
            self.indexedPointsSum = indexedPointsSum
            self.infraCpuAvg = infraCpuAvg
            self.infraCpuDefaultInfraHostVcpuAgentAvg = infraCpuDefaultInfraHostVcpuAgentAvg
            self.infraCpuDefaultInfraHostVcpuAgentBasicAvg = infraCpuDefaultInfraHostVcpuAgentBasicAvg
            self.infraCpuDefaultInfraHostVcpuAgentBasicSum = infraCpuDefaultInfraHostVcpuAgentBasicSum
            self.infraCpuDefaultInfraHostVcpuAgentSum = infraCpuDefaultInfraHostVcpuAgentSum
            self.infraCpuDefaultInfraHostVcpuAwsAvg = infraCpuDefaultInfraHostVcpuAwsAvg
            self.infraCpuDefaultInfraHostVcpuAwsSum = infraCpuDefaultInfraHostVcpuAwsSum
            self.infraCpuDefaultInfraHostVcpuAzureAvg = infraCpuDefaultInfraHostVcpuAzureAvg
            self.infraCpuDefaultInfraHostVcpuAzureSum = infraCpuDefaultInfraHostVcpuAzureSum
            self.infraCpuDefaultInfraHostVcpuGcpAvg = infraCpuDefaultInfraHostVcpuGcpAvg
            self.infraCpuDefaultInfraHostVcpuGcpSum = infraCpuDefaultInfraHostVcpuGcpSum
            self.infraCpuDefaultInfraHostVcpuNutanixAvg = infraCpuDefaultInfraHostVcpuNutanixAvg
            self.infraCpuDefaultInfraHostVcpuNutanixBasicAvg = infraCpuDefaultInfraHostVcpuNutanixBasicAvg
            self.infraCpuDefaultInfraHostVcpuNutanixBasicSum = infraCpuDefaultInfraHostVcpuNutanixBasicSum
            self.infraCpuDefaultInfraHostVcpuNutanixSum = infraCpuDefaultInfraHostVcpuNutanixSum
            self.infraCpuDefaultInfraHostVcpuOpentelemetryAvg = infraCpuDefaultInfraHostVcpuOpentelemetryAvg
            self.infraCpuDefaultInfraHostVcpuOpentelemetrySum = infraCpuDefaultInfraHostVcpuOpentelemetrySum
            self.infraCpuObservedInfraHostVcpuAgentAvg = infraCpuObservedInfraHostVcpuAgentAvg
            self.infraCpuObservedInfraHostVcpuAgentSum = infraCpuObservedInfraHostVcpuAgentSum
            self.infraCpuObservedInfraHostVcpuAwsAvg = infraCpuObservedInfraHostVcpuAwsAvg
            self.infraCpuObservedInfraHostVcpuAwsSum = infraCpuObservedInfraHostVcpuAwsSum
            self.infraCpuObservedInfraHostVcpuAzureAvg = infraCpuObservedInfraHostVcpuAzureAvg
            self.infraCpuObservedInfraHostVcpuAzureSum = infraCpuObservedInfraHostVcpuAzureSum
            self.infraCpuObservedInfraHostVcpuGcpAvg = infraCpuObservedInfraHostVcpuGcpAvg
            self.infraCpuObservedInfraHostVcpuGcpSum = infraCpuObservedInfraHostVcpuGcpSum
            self.infraCpuObservedInfraHostVcpuNutanixAvg = infraCpuObservedInfraHostVcpuNutanixAvg
            self.infraCpuObservedInfraHostVcpuNutanixSum = infraCpuObservedInfraHostVcpuNutanixSum
            self.infraCpuObservedInfraHostVcpuOpentelemetryAvg = infraCpuObservedInfraHostVcpuOpentelemetryAvg
            self.infraCpuObservedInfraHostVcpuOpentelemetrySum = infraCpuObservedInfraHostVcpuOpentelemetrySum
            self.infraCpuSum = infraCpuSum
            self.infraEdgeMonitoringDevicesTop99p = infraEdgeMonitoringDevicesTop99p
            self.infraHostBasicInfraBasicAgentTop99p = infraHostBasicInfraBasicAgentTop99p
            self.infraHostBasicInfraBasicVsphereTop99p = infraHostBasicInfraBasicVsphereTop99p
            self.infraHostBasicTop99p = infraHostBasicTop99p
            self.infraHostTop99p = infraHostTop99p
            self.infraStorageMgmtObjectsCountAvg = infraStorageMgmtObjectsCountAvg
            self.ingestPointsSum = ingestPointsSum
            self.ingestedEventsBytesSum = ingestedEventsBytesSum
            self.iotApmHostSum = iotApmHostSum
            self.iotApmHostTop99p = iotApmHostTop99p
            self.iotDeviceAggSum = iotDeviceAggSum
            self.iotDeviceTop99pSum = iotDeviceTop99pSum
            self.llmObservability15DayRetentionSpansSum = llmObservability15DayRetentionSpansSum
            self.llmObservability30DayRetentionSpansSum = llmObservability30DayRetentionSpansSum
            self.llmObservability60DayRetentionSpansSum = llmObservability60DayRetentionSpansSum
            self.llmObservability90DayRetentionSpansSum = llmObservability90DayRetentionSpansSum
            self.llmObservabilityMinSpendSum = llmObservabilityMinSpendSum
            self.llmObservabilitySum = llmObservabilitySum
            self.logsArchiveSearchGbScannedSum = logsArchiveSearchGbScannedSum
            self.metricNamesSum = metricNamesSum
            self.mobileRumLiteSessionCountSum = mobileRumLiteSessionCountSum
            self.mobileRumSessionCountAndroidSum = mobileRumSessionCountAndroidSum
            self.mobileRumSessionCountFlutterSum = mobileRumSessionCountFlutterSum
            self.mobileRumSessionCountIosSum = mobileRumSessionCountIosSum
            self.mobileRumSessionCountReactnativeSum = mobileRumSessionCountReactnativeSum
            self.mobileRumSessionCountRokuSum = mobileRumSessionCountRokuSum
            self.mobileRumSessionCountSum = mobileRumSessionCountSum
            self.mobileRumUnitsSum = mobileRumUnitsSum
            self.name = name
            self.ndmNetflowEventsSum = ndmNetflowEventsSum
            self.netflowIndexedEventsCountSum = netflowIndexedEventsCountSum
            self.networkDeviceWirelessTop99p = networkDeviceWirelessTop99p
            self.networkPathSum = networkPathSum
            self.npmHostTop99p = npmHostTop99p
            self.observabilityPipelinesBytesProcessedSum = observabilityPipelinesBytesProcessedSum
            self.ociHostSum = ociHostSum
            self.ociHostTop99p = ociHostTop99p
            self.onCallSeatHwm = onCallSeatHwm
            self.onlineArchiveEventsCountSum = onlineArchiveEventsCountSum
            self.opentelemetryApmHostTop99p = opentelemetryApmHostTop99p
            self.opentelemetryHostTop99p = opentelemetryHostTop99p
            self.productAnalyticsSum = productAnalyticsSum
            self.profilingAasCountTop99p = profilingAasCountTop99p
            self.profilingHostTop99p = profilingHostTop99p
            self.proxmoxHostSum = proxmoxHostSum
            self.proxmoxHostTop99p = proxmoxHostTop99p
            self.publicId = publicId
            self.publishedAppHwm = publishedAppHwm
            self.region = region
            self.rumBrowserAndMobileSessionCount = rumBrowserAndMobileSessionCount
            self.rumBrowserLegacySessionCountSum = rumBrowserLegacySessionCountSum
            self.rumBrowserLiteSessionCountSum = rumBrowserLiteSessionCountSum
            self.rumBrowserReplaySessionCountSum = rumBrowserReplaySessionCountSum
            self.rumIndexedSessionsSum = rumIndexedSessionsSum
            self.rumIngestedSessionsSum = rumIngestedSessionsSum
            self.rumLiteSessionCountSum = rumLiteSessionCountSum
            self.rumMobileLegacySessionCountAndroidSum = rumMobileLegacySessionCountAndroidSum
            self.rumMobileLegacySessionCountFlutterSum = rumMobileLegacySessionCountFlutterSum
            self.rumMobileLegacySessionCountIosSum = rumMobileLegacySessionCountIosSum
            self.rumMobileLegacySessionCountReactnativeSum = rumMobileLegacySessionCountReactnativeSum
            self.rumMobileLegacySessionCountRokuSum = rumMobileLegacySessionCountRokuSum
            self.rumMobileLiteSessionCountAndroidSum = rumMobileLiteSessionCountAndroidSum
            self.rumMobileLiteSessionCountFlutterSum = rumMobileLiteSessionCountFlutterSum
            self.rumMobileLiteSessionCountIosSum = rumMobileLiteSessionCountIosSum
            self.rumMobileLiteSessionCountKotlinmultiplatformSum = rumMobileLiteSessionCountKotlinmultiplatformSum
            self.rumMobileLiteSessionCountReactnativeSum = rumMobileLiteSessionCountReactnativeSum
            self.rumMobileLiteSessionCountRokuSum = rumMobileLiteSessionCountRokuSum
            self.rumMobileLiteSessionCountUnitySum = rumMobileLiteSessionCountUnitySum
            self.rumMobileReplaySessionCountAndroidSum = rumMobileReplaySessionCountAndroidSum
            self.rumMobileReplaySessionCountIosSum = rumMobileReplaySessionCountIosSum
            self.rumMobileReplaySessionCountKotlinmultiplatformSum = rumMobileReplaySessionCountKotlinmultiplatformSum
            self.rumMobileReplaySessionCountReactnativeSum = rumMobileReplaySessionCountReactnativeSum
            self.rumReplaySessionCountSum = rumReplaySessionCountSum
            self.rumSessionCountSum = rumSessionCountSum
            self.rumSessionReplayAddOnSum = rumSessionReplayAddOnSum
            self.rumTotalSessionCountSum = rumTotalSessionCountSum
            self.rumUnitsSum = rumUnitsSum
            self.scaFargateCountAvg = scaFargateCountAvg
            self.scaFargateCountHwm = scaFargateCountHwm
            self.sdsApmScannedBytesSum = sdsApmScannedBytesSum
            self.sdsEventsScannedBytesSum = sdsEventsScannedBytesSum
            self.sdsLogsScannedBytesSum = sdsLogsScannedBytesSum
            self.sdsRumScannedBytesSum = sdsRumScannedBytesSum
            self.sdsTotalScannedBytesSum = sdsTotalScannedBytesSum
            self.serverlessAppsApmApmAzureAppserviceInstancesAvg = serverlessAppsApmApmAzureAppserviceInstancesAvg
            self.serverlessAppsApmApmAzureAzurefunctionInstancesAvg = serverlessAppsApmApmAzureAzurefunctionInstancesAvg
            self.serverlessAppsApmApmAzureContainerappInstancesAvg = serverlessAppsApmApmAzureContainerappInstancesAvg
            self.serverlessAppsApmApmFargateEcsTasksAvg = serverlessAppsApmApmFargateEcsTasksAvg
            self.serverlessAppsApmApmGcpCloudfunctionInstancesAvg = serverlessAppsApmApmGcpCloudfunctionInstancesAvg
            self.serverlessAppsApmApmGcpCloudrunInstancesAvg = serverlessAppsApmApmGcpCloudrunInstancesAvg
            self.serverlessAppsApmApmGcpGkeAutopilotPodsAvg = serverlessAppsApmApmGcpGkeAutopilotPodsAvg
            self.serverlessAppsApmAvg = serverlessAppsApmAvg
            self.serverlessAppsApmExclFargateApmAzureAppserviceInstancesAvg = serverlessAppsApmExclFargateApmAzureAppserviceInstancesAvg
            self.serverlessAppsApmExclFargateApmAzureAzurefunctionInstancesAvg = serverlessAppsApmExclFargateApmAzureAzurefunctionInstancesAvg
            self.serverlessAppsApmExclFargateApmAzureContainerappInstancesAvg = serverlessAppsApmExclFargateApmAzureContainerappInstancesAvg
            self.serverlessAppsApmExclFargateApmGcpCloudfunctionInstancesAvg = serverlessAppsApmExclFargateApmGcpCloudfunctionInstancesAvg
            self.serverlessAppsApmExclFargateApmGcpCloudrunInstancesAvg = serverlessAppsApmExclFargateApmGcpCloudrunInstancesAvg
            self.serverlessAppsApmExclFargateApmGcpGkeAutopilotPodsAvg = serverlessAppsApmExclFargateApmGcpGkeAutopilotPodsAvg
            self.serverlessAppsApmExclFargateAvg = serverlessAppsApmExclFargateAvg
            self.serverlessAppsAzureContainerAppInstancesAvg = serverlessAppsAzureContainerAppInstancesAvg
            self.serverlessAppsAzureCountAvg = serverlessAppsAzureCountAvg
            self.serverlessAppsAzureFunctionAppInstancesAvg = serverlessAppsAzureFunctionAppInstancesAvg
            self.serverlessAppsAzureWebAppInstancesAvg = serverlessAppsAzureWebAppInstancesAvg
            self.serverlessAppsDsmFargateTasksAvg = serverlessAppsDsmFargateTasksAvg
            self.serverlessAppsEcsAvg = serverlessAppsEcsAvg
            self.serverlessAppsEksAvg = serverlessAppsEksAvg
            self.serverlessAppsExclFargateAvg = serverlessAppsExclFargateAvg
            self.serverlessAppsExclFargateAzureContainerAppInstancesAvg = serverlessAppsExclFargateAzureContainerAppInstancesAvg
            self.serverlessAppsExclFargateAzureFunctionAppInstancesAvg = serverlessAppsExclFargateAzureFunctionAppInstancesAvg
            self.serverlessAppsExclFargateAzureWebAppInstancesAvg = serverlessAppsExclFargateAzureWebAppInstancesAvg
            self.serverlessAppsExclFargateGoogleCloudFunctionsInstancesAvg = serverlessAppsExclFargateGoogleCloudFunctionsInstancesAvg
            self.serverlessAppsExclFargateGoogleCloudRunInstancesAvg = serverlessAppsExclFargateGoogleCloudRunInstancesAvg
            self.serverlessAppsExclFargateInfraGcpGkeAutopilotPodsAvg = serverlessAppsExclFargateInfraGcpGkeAutopilotPodsAvg
            self.serverlessAppsGoogleCloudFunctionsInstancesAvg = serverlessAppsGoogleCloudFunctionsInstancesAvg
            self.serverlessAppsGoogleCloudRunInstancesAvg = serverlessAppsGoogleCloudRunInstancesAvg
            self.serverlessAppsGoogleCountAvg = serverlessAppsGoogleCountAvg
            self.serverlessAppsInfraGcpGkeAutopilotPodsAvg = serverlessAppsInfraGcpGkeAutopilotPodsAvg
            self.serverlessAppsTotalCountAvg = serverlessAppsTotalCountAvg
            self.siem12MoRetentionSum = siem12MoRetentionSum
            self.siem6MoRetentionSum = siem6MoRetentionSum
            self.siemAnalyzedLogsAddOnCountSum = siemAnalyzedLogsAddOnCountSum
            self.snmpDeviceCountSum = snmpDeviceCountSum
            self.snmpDeviceCountTop99p = snmpDeviceCountTop99p
            self.syntheticsBrowserCheckCallsCountSum = syntheticsBrowserCheckCallsCountSum
            self.syntheticsCheckCallsCountSum = syntheticsCheckCallsCountSum
            self.syntheticsMobileTestRunsSum = syntheticsMobileTestRunsSum
            self.syntheticsParallelTestingMaxSlotsHwm = syntheticsParallelTestingMaxSlotsHwm
            self.traceSearchIndexedEventsCountSum = traceSearchIndexedEventsCountSum
            self.twolIngestedEventsBytesSum = twolIngestedEventsBytesSum
            self.universalServiceMonitoringHostTop99p = universalServiceMonitoringHostTop99p
            self.vsphereHostTop99p = vsphereHostTop99p
            self.vulnManagementHostCountTop99p = vulnManagementHostCountTop99p
            self.workflowExecutionsUsageSum = workflowExecutionsUsageSum
        }
    }
}
