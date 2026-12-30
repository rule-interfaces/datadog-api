import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonthlyUsageAttributionValues: Hashable, Sendable, JSON.Coded {
        public var apiPercentage: Double?
        public var apiUsage: Double?
        public var apmFargatePercentage: Double?
        public var apmFargateUsage: Double?
        public var apmHostPercentage: Double?
        public var apmHostUsage: Double?
        public var apmUsmPercentage: Double?
        public var apmUsmUsage: Double?
        public var appsecFargatePercentage: Double?
        public var appsecFargateUsage: Double?
        public var appsecPercentage: Double?
        public var appsecUsage: Double?
        public var asmServerlessTracedInvocationsPercentage: Double?
        public var asmServerlessTracedInvocationsUsage: Double?
        public var bitsAiInvestigationsPercentage: Double?
        public var bitsAiInvestigationsUsage: Double?
        public var browserPercentage: Double?
        public var browserUsage: Double?
        public var ciCodeCoverageCommittersPercentage: Double?
        public var ciCodeCoverageCommittersUsage: Double?
        public var ciPipelineIndexedSpansPercentage: Double?
        public var ciPipelineIndexedSpansUsage: Double?
        public var ciTestIndexedSpansPercentage: Double?
        public var ciTestIndexedSpansUsage: Double?
        public var ciVisibilityItrPercentage: Double?
        public var ciVisibilityItrUsage: Double?
        public var cloudSiemPercentage: Double?
        public var cloudSiemUsage: Double?
        public var codeSecurityHostPercentage: Double?
        public var codeSecurityHostUsage: Double?
        public var containerExclAgentPercentage: Double?
        public var containerExclAgentUsage: Double?
        public var containerPercentage: Double?
        public var containerUsage: Double?
        public var cspmContainersPercentage: Double?
        public var cspmContainersUsage: Double?
        public var cspmHostsPercentage: Double?
        public var cspmHostsUsage: Double?
        public var customEventPercentage: Double?
        public var customEventUsage: Double?
        public var customIngestedTimeseriesPercentage: Double?
        public var customIngestedTimeseriesUsage: Double?
        public var customTimeseriesPercentage: Double?
        public var customTimeseriesUsage: Double?
        public var cwsContainersPercentage: Double?
        public var cwsContainersUsage: Double?
        public var cwsFargateTaskPercentage: Double?
        public var cwsFargateTaskUsage: Double?
        public var cwsHostsPercentage: Double?
        public var cwsHostsUsage: Double?
        public var dataJobsMonitoringUsage: Double?
        public var dataStreamMonitoringUsage: Double?
        public var dbmHostsPercentage: Double?
        public var dbmHostsUsage: Double?
        public var dbmQueriesPercentage: Double?
        public var dbmQueriesUsage: Double?
        public var errorTrackingPercentage: Double?
        public var errorTrackingUsage: Double?
        public var estimatedIndexedSpansPercentage: Double?
        public var estimatedIndexedSpansUsage: Double?
        public var estimatedIngestedSpansPercentage: Double?
        public var estimatedIngestedSpansUsage: Double?
        public var fargatePercentage: Double?
        public var fargateUsage: Double?
        public var flexLogsStarterPercentage: Double?
        public var flexLogsStarterUsage: Double?
        public var flexStoredLogsPercentage: Double?
        public var flexStoredLogsUsage: Double?
        public var functionsPercentage: Double?
        public var functionsUsage: Double?
        public var incidentManagementMonthlyActiveUsersPercentage: Double?
        public var incidentManagementMonthlyActiveUsersUsage: Double?
        public var indexedSpansPercentage: Double?
        public var indexedSpansUsage: Double?
        public var infraHostBasicPercentage: Double?
        public var infraHostBasicUsage: Double?
        public var infraHostPercentage: Double?
        public var infraHostUsage: Double?
        public var ingestedLogsBytesPercentage: Double?
        public var ingestedLogsBytesUsage: Double?
        public var ingestedSpansBytesPercentage: Double?
        public var ingestedSpansBytesUsage: Double?
        public var invocationsPercentage: Double?
        public var invocationsUsage: Double?
        public var lambdaTracedInvocationsPercentage: Double?
        public var lambdaTracedInvocationsUsage: Double?
        public var llmObservabilityPercentage: Double?
        public var llmObservabilityUsage: Double?
        public var llmSpansPercentage: Double?
        public var llmSpansUsage: Double?
        @Named("logs_indexed_15day_percentage")
        public var logsIndexed15DayPercentage: Double?
        @Named("logs_indexed_15day_usage")
        public var logsIndexed15DayUsage: Double?
        @Named("logs_indexed_180day_percentage")
        public var logsIndexed180DayPercentage: Double?
        @Named("logs_indexed_180day_usage")
        public var logsIndexed180DayUsage: Double?
        @Named("logs_indexed_1day_percentage")
        public var logsIndexed1DayPercentage: Double?
        @Named("logs_indexed_1day_usage")
        public var logsIndexed1DayUsage: Double?
        @Named("logs_indexed_30day_percentage")
        public var logsIndexed30DayPercentage: Double?
        @Named("logs_indexed_30day_usage")
        public var logsIndexed30DayUsage: Double?
        @Named("logs_indexed_360day_percentage")
        public var logsIndexed360DayPercentage: Double?
        @Named("logs_indexed_360day_usage")
        public var logsIndexed360DayUsage: Double?
        @Named("logs_indexed_3day_percentage")
        public var logsIndexed3DayPercentage: Double?
        @Named("logs_indexed_3day_usage")
        public var logsIndexed3DayUsage: Double?
        @Named("logs_indexed_45day_percentage")
        public var logsIndexed45DayPercentage: Double?
        @Named("logs_indexed_45day_usage")
        public var logsIndexed45DayUsage: Double?
        @Named("logs_indexed_60day_percentage")
        public var logsIndexed60DayPercentage: Double?
        @Named("logs_indexed_60day_usage")
        public var logsIndexed60DayUsage: Double?
        @Named("logs_indexed_7day_percentage")
        public var logsIndexed7DayPercentage: Double?
        @Named("logs_indexed_7day_usage")
        public var logsIndexed7DayUsage: Double?
        @Named("logs_indexed_90day_percentage")
        public var logsIndexed90DayPercentage: Double?
        @Named("logs_indexed_90day_usage")
        public var logsIndexed90DayUsage: Double?
        public var logsIndexedCustomRetentionPercentage: Double?
        public var logsIndexedCustomRetentionUsage: Double?
        public var mobileAppTestingPercentage: Double?
        public var mobileAppTestingUsage: Double?
        public var ndmNetflowPercentage: Double?
        public var ndmNetflowUsage: Double?
        public var networkDeviceWirelessPercentage: Double?
        public var networkDeviceWirelessUsage: Double?
        public var npmHostPercentage: Double?
        public var npmHostUsage: Double?
        public var obsPipelineBytesPercentage: Double?
        public var obsPipelineBytesUsage: Double?
        public var obsPipelinesVcpuPercentage: Double?
        public var obsPipelinesVcpuUsage: Double?
        public var onlineArchivePercentage: Double?
        public var onlineArchiveUsage: Double?
        public var productAnalyticsSessionPercentage: Double?
        public var productAnalyticsSessionUsage: Double?
        public var profiledContainerPercentage: Double?
        public var profiledContainerUsage: Double?
        public var profiledFargatePercentage: Double?
        public var profiledFargateUsage: Double?
        public var profiledHostPercentage: Double?
        public var profiledHostUsage: Double?
        public var publishedAppPercentage: Double?
        public var publishedAppUsage: Double?
        public var rumBrowserMobileSessionsPercentage: Double?
        public var rumBrowserMobileSessionsUsage: Double?
        public var rumIngestedPercentage: Double?
        public var rumIngestedUsage: Double?
        public var rumInvestigatePercentage: Double?
        public var rumInvestigateUsage: Double?
        public var rumReplaySessionsPercentage: Double?
        public var rumReplaySessionsUsage: Double?
        public var rumSessionReplayAddOnPercentage: Double?
        public var rumSessionReplayAddOnUsage: Double?
        public var scaFargatePercentage: Double?
        public var scaFargateUsage: Double?
        public var sdsScannedBytesPercentage: Double?
        public var sdsScannedBytesUsage: Double?
        public var serverlessAppsApmPercentage: Double?
        public var serverlessAppsApmUsage: Double?
        public var serverlessAppsPercentage: Double?
        public var serverlessAppsUsage: Double?
        @Named("siem_12mo_retention_percentage")
        public var siem12MoRetentionPercentage: Double?
        @Named("siem_12mo_retention_usage")
        public var siem12MoRetentionUsage: Double?
        @Named("siem_6mo_retention_percentage")
        public var siem6MoRetentionPercentage: Double?
        @Named("siem_6mo_retention_usage")
        public var siem6MoRetentionUsage: Double?
        public var siemAnalyzedLogsAddOnPercentage: Double?
        public var siemAnalyzedLogsAddOnUsage: Double?
        public var siemIngestedBytesPercentage: Double?
        public var siemIngestedBytesUsage: Double?
        public var snmpPercentage: Double?
        public var snmpUsage: Double?
        public var universalServiceMonitoringPercentage: Double?
        public var universalServiceMonitoringUsage: Double?
        public var vulnManagementHostsPercentage: Double?
        public var vulnManagementHostsUsage: Double?
        public var workflowExecutionsPercentage: Double?
        public var workflowExecutionsUsage: Double?

        @inline(never)
        public init(
            apiPercentage: Double? = nil,
            apiUsage: Double? = nil,
            apmFargatePercentage: Double? = nil,
            apmFargateUsage: Double? = nil,
            apmHostPercentage: Double? = nil,
            apmHostUsage: Double? = nil,
            apmUsmPercentage: Double? = nil,
            apmUsmUsage: Double? = nil,
            appsecFargatePercentage: Double? = nil,
            appsecFargateUsage: Double? = nil,
            appsecPercentage: Double? = nil,
            appsecUsage: Double? = nil,
            asmServerlessTracedInvocationsPercentage: Double? = nil,
            asmServerlessTracedInvocationsUsage: Double? = nil,
            bitsAiInvestigationsPercentage: Double? = nil,
            bitsAiInvestigationsUsage: Double? = nil,
            browserPercentage: Double? = nil,
            browserUsage: Double? = nil,
            ciCodeCoverageCommittersPercentage: Double? = nil,
            ciCodeCoverageCommittersUsage: Double? = nil,
            ciPipelineIndexedSpansPercentage: Double? = nil,
            ciPipelineIndexedSpansUsage: Double? = nil,
            ciTestIndexedSpansPercentage: Double? = nil,
            ciTestIndexedSpansUsage: Double? = nil,
            ciVisibilityItrPercentage: Double? = nil,
            ciVisibilityItrUsage: Double? = nil,
            cloudSiemPercentage: Double? = nil,
            cloudSiemUsage: Double? = nil,
            codeSecurityHostPercentage: Double? = nil,
            codeSecurityHostUsage: Double? = nil,
            containerExclAgentPercentage: Double? = nil,
            containerExclAgentUsage: Double? = nil,
            containerPercentage: Double? = nil,
            containerUsage: Double? = nil,
            cspmContainersPercentage: Double? = nil,
            cspmContainersUsage: Double? = nil,
            cspmHostsPercentage: Double? = nil,
            cspmHostsUsage: Double? = nil,
            customEventPercentage: Double? = nil,
            customEventUsage: Double? = nil,
            customIngestedTimeseriesPercentage: Double? = nil,
            customIngestedTimeseriesUsage: Double? = nil,
            customTimeseriesPercentage: Double? = nil,
            customTimeseriesUsage: Double? = nil,
            cwsContainersPercentage: Double? = nil,
            cwsContainersUsage: Double? = nil,
            cwsFargateTaskPercentage: Double? = nil,
            cwsFargateTaskUsage: Double? = nil,
            cwsHostsPercentage: Double? = nil,
            cwsHostsUsage: Double? = nil,
            dataJobsMonitoringUsage: Double? = nil,
            dataStreamMonitoringUsage: Double? = nil,
            dbmHostsPercentage: Double? = nil,
            dbmHostsUsage: Double? = nil,
            dbmQueriesPercentage: Double? = nil,
            dbmQueriesUsage: Double? = nil,
            errorTrackingPercentage: Double? = nil,
            errorTrackingUsage: Double? = nil,
            estimatedIndexedSpansPercentage: Double? = nil,
            estimatedIndexedSpansUsage: Double? = nil,
            estimatedIngestedSpansPercentage: Double? = nil,
            estimatedIngestedSpansUsage: Double? = nil,
            fargatePercentage: Double? = nil,
            fargateUsage: Double? = nil,
            flexLogsStarterPercentage: Double? = nil,
            flexLogsStarterUsage: Double? = nil,
            flexStoredLogsPercentage: Double? = nil,
            flexStoredLogsUsage: Double? = nil,
            functionsPercentage: Double? = nil,
            functionsUsage: Double? = nil,
            incidentManagementMonthlyActiveUsersPercentage: Double? = nil,
            incidentManagementMonthlyActiveUsersUsage: Double? = nil,
            indexedSpansPercentage: Double? = nil,
            indexedSpansUsage: Double? = nil,
            infraHostBasicPercentage: Double? = nil,
            infraHostBasicUsage: Double? = nil,
            infraHostPercentage: Double? = nil,
            infraHostUsage: Double? = nil,
            ingestedLogsBytesPercentage: Double? = nil,
            ingestedLogsBytesUsage: Double? = nil,
            ingestedSpansBytesPercentage: Double? = nil,
            ingestedSpansBytesUsage: Double? = nil,
            invocationsPercentage: Double? = nil,
            invocationsUsage: Double? = nil,
            lambdaTracedInvocationsPercentage: Double? = nil,
            lambdaTracedInvocationsUsage: Double? = nil,
            llmObservabilityPercentage: Double? = nil,
            llmObservabilityUsage: Double? = nil,
            llmSpansPercentage: Double? = nil,
            llmSpansUsage: Double? = nil,
            logsIndexed15DayPercentage: Double? = nil,
            logsIndexed15DayUsage: Double? = nil,
            logsIndexed180DayPercentage: Double? = nil,
            logsIndexed180DayUsage: Double? = nil,
            logsIndexed1DayPercentage: Double? = nil,
            logsIndexed1DayUsage: Double? = nil,
            logsIndexed30DayPercentage: Double? = nil,
            logsIndexed30DayUsage: Double? = nil,
            logsIndexed360DayPercentage: Double? = nil,
            logsIndexed360DayUsage: Double? = nil,
            logsIndexed3DayPercentage: Double? = nil,
            logsIndexed3DayUsage: Double? = nil,
            logsIndexed45DayPercentage: Double? = nil,
            logsIndexed45DayUsage: Double? = nil,
            logsIndexed60DayPercentage: Double? = nil,
            logsIndexed60DayUsage: Double? = nil,
            logsIndexed7DayPercentage: Double? = nil,
            logsIndexed7DayUsage: Double? = nil,
            logsIndexed90DayPercentage: Double? = nil,
            logsIndexed90DayUsage: Double? = nil,
            logsIndexedCustomRetentionPercentage: Double? = nil,
            logsIndexedCustomRetentionUsage: Double? = nil,
            mobileAppTestingPercentage: Double? = nil,
            mobileAppTestingUsage: Double? = nil,
            ndmNetflowPercentage: Double? = nil,
            ndmNetflowUsage: Double? = nil,
            networkDeviceWirelessPercentage: Double? = nil,
            networkDeviceWirelessUsage: Double? = nil,
            npmHostPercentage: Double? = nil,
            npmHostUsage: Double? = nil,
            obsPipelineBytesPercentage: Double? = nil,
            obsPipelineBytesUsage: Double? = nil,
            obsPipelinesVcpuPercentage: Double? = nil,
            obsPipelinesVcpuUsage: Double? = nil,
            onlineArchivePercentage: Double? = nil,
            onlineArchiveUsage: Double? = nil,
            productAnalyticsSessionPercentage: Double? = nil,
            productAnalyticsSessionUsage: Double? = nil,
            profiledContainerPercentage: Double? = nil,
            profiledContainerUsage: Double? = nil,
            profiledFargatePercentage: Double? = nil,
            profiledFargateUsage: Double? = nil,
            profiledHostPercentage: Double? = nil,
            profiledHostUsage: Double? = nil,
            publishedAppPercentage: Double? = nil,
            publishedAppUsage: Double? = nil,
            rumBrowserMobileSessionsPercentage: Double? = nil,
            rumBrowserMobileSessionsUsage: Double? = nil,
            rumIngestedPercentage: Double? = nil,
            rumIngestedUsage: Double? = nil,
            rumInvestigatePercentage: Double? = nil,
            rumInvestigateUsage: Double? = nil,
            rumReplaySessionsPercentage: Double? = nil,
            rumReplaySessionsUsage: Double? = nil,
            rumSessionReplayAddOnPercentage: Double? = nil,
            rumSessionReplayAddOnUsage: Double? = nil,
            scaFargatePercentage: Double? = nil,
            scaFargateUsage: Double? = nil,
            sdsScannedBytesPercentage: Double? = nil,
            sdsScannedBytesUsage: Double? = nil,
            serverlessAppsApmPercentage: Double? = nil,
            serverlessAppsApmUsage: Double? = nil,
            serverlessAppsPercentage: Double? = nil,
            serverlessAppsUsage: Double? = nil,
            siem12MoRetentionPercentage: Double? = nil,
            siem12MoRetentionUsage: Double? = nil,
            siem6MoRetentionPercentage: Double? = nil,
            siem6MoRetentionUsage: Double? = nil,
            siemAnalyzedLogsAddOnPercentage: Double? = nil,
            siemAnalyzedLogsAddOnUsage: Double? = nil,
            siemIngestedBytesPercentage: Double? = nil,
            siemIngestedBytesUsage: Double? = nil,
            snmpPercentage: Double? = nil,
            snmpUsage: Double? = nil,
            universalServiceMonitoringPercentage: Double? = nil,
            universalServiceMonitoringUsage: Double? = nil,
            vulnManagementHostsPercentage: Double? = nil,
            vulnManagementHostsUsage: Double? = nil,
            workflowExecutionsPercentage: Double? = nil,
            workflowExecutionsUsage: Double? = nil
        ) {
            self.apiPercentage = apiPercentage
            self.apiUsage = apiUsage
            self.apmFargatePercentage = apmFargatePercentage
            self.apmFargateUsage = apmFargateUsage
            self.apmHostPercentage = apmHostPercentage
            self.apmHostUsage = apmHostUsage
            self.apmUsmPercentage = apmUsmPercentage
            self.apmUsmUsage = apmUsmUsage
            self.appsecFargatePercentage = appsecFargatePercentage
            self.appsecFargateUsage = appsecFargateUsage
            self.appsecPercentage = appsecPercentage
            self.appsecUsage = appsecUsage
            self.asmServerlessTracedInvocationsPercentage = asmServerlessTracedInvocationsPercentage
            self.asmServerlessTracedInvocationsUsage = asmServerlessTracedInvocationsUsage
            self.bitsAiInvestigationsPercentage = bitsAiInvestigationsPercentage
            self.bitsAiInvestigationsUsage = bitsAiInvestigationsUsage
            self.browserPercentage = browserPercentage
            self.browserUsage = browserUsage
            self.ciCodeCoverageCommittersPercentage = ciCodeCoverageCommittersPercentage
            self.ciCodeCoverageCommittersUsage = ciCodeCoverageCommittersUsage
            self.ciPipelineIndexedSpansPercentage = ciPipelineIndexedSpansPercentage
            self.ciPipelineIndexedSpansUsage = ciPipelineIndexedSpansUsage
            self.ciTestIndexedSpansPercentage = ciTestIndexedSpansPercentage
            self.ciTestIndexedSpansUsage = ciTestIndexedSpansUsage
            self.ciVisibilityItrPercentage = ciVisibilityItrPercentage
            self.ciVisibilityItrUsage = ciVisibilityItrUsage
            self.cloudSiemPercentage = cloudSiemPercentage
            self.cloudSiemUsage = cloudSiemUsage
            self.codeSecurityHostPercentage = codeSecurityHostPercentage
            self.codeSecurityHostUsage = codeSecurityHostUsage
            self.containerExclAgentPercentage = containerExclAgentPercentage
            self.containerExclAgentUsage = containerExclAgentUsage
            self.containerPercentage = containerPercentage
            self.containerUsage = containerUsage
            self.cspmContainersPercentage = cspmContainersPercentage
            self.cspmContainersUsage = cspmContainersUsage
            self.cspmHostsPercentage = cspmHostsPercentage
            self.cspmHostsUsage = cspmHostsUsage
            self.customEventPercentage = customEventPercentage
            self.customEventUsage = customEventUsage
            self.customIngestedTimeseriesPercentage = customIngestedTimeseriesPercentage
            self.customIngestedTimeseriesUsage = customIngestedTimeseriesUsage
            self.customTimeseriesPercentage = customTimeseriesPercentage
            self.customTimeseriesUsage = customTimeseriesUsage
            self.cwsContainersPercentage = cwsContainersPercentage
            self.cwsContainersUsage = cwsContainersUsage
            self.cwsFargateTaskPercentage = cwsFargateTaskPercentage
            self.cwsFargateTaskUsage = cwsFargateTaskUsage
            self.cwsHostsPercentage = cwsHostsPercentage
            self.cwsHostsUsage = cwsHostsUsage
            self.dataJobsMonitoringUsage = dataJobsMonitoringUsage
            self.dataStreamMonitoringUsage = dataStreamMonitoringUsage
            self.dbmHostsPercentage = dbmHostsPercentage
            self.dbmHostsUsage = dbmHostsUsage
            self.dbmQueriesPercentage = dbmQueriesPercentage
            self.dbmQueriesUsage = dbmQueriesUsage
            self.errorTrackingPercentage = errorTrackingPercentage
            self.errorTrackingUsage = errorTrackingUsage
            self.estimatedIndexedSpansPercentage = estimatedIndexedSpansPercentage
            self.estimatedIndexedSpansUsage = estimatedIndexedSpansUsage
            self.estimatedIngestedSpansPercentage = estimatedIngestedSpansPercentage
            self.estimatedIngestedSpansUsage = estimatedIngestedSpansUsage
            self.fargatePercentage = fargatePercentage
            self.fargateUsage = fargateUsage
            self.flexLogsStarterPercentage = flexLogsStarterPercentage
            self.flexLogsStarterUsage = flexLogsStarterUsage
            self.flexStoredLogsPercentage = flexStoredLogsPercentage
            self.flexStoredLogsUsage = flexStoredLogsUsage
            self.functionsPercentage = functionsPercentage
            self.functionsUsage = functionsUsage
            self.incidentManagementMonthlyActiveUsersPercentage = incidentManagementMonthlyActiveUsersPercentage
            self.incidentManagementMonthlyActiveUsersUsage = incidentManagementMonthlyActiveUsersUsage
            self.indexedSpansPercentage = indexedSpansPercentage
            self.indexedSpansUsage = indexedSpansUsage
            self.infraHostBasicPercentage = infraHostBasicPercentage
            self.infraHostBasicUsage = infraHostBasicUsage
            self.infraHostPercentage = infraHostPercentage
            self.infraHostUsage = infraHostUsage
            self.ingestedLogsBytesPercentage = ingestedLogsBytesPercentage
            self.ingestedLogsBytesUsage = ingestedLogsBytesUsage
            self.ingestedSpansBytesPercentage = ingestedSpansBytesPercentage
            self.ingestedSpansBytesUsage = ingestedSpansBytesUsage
            self.invocationsPercentage = invocationsPercentage
            self.invocationsUsage = invocationsUsage
            self.lambdaTracedInvocationsPercentage = lambdaTracedInvocationsPercentage
            self.lambdaTracedInvocationsUsage = lambdaTracedInvocationsUsage
            self.llmObservabilityPercentage = llmObservabilityPercentage
            self.llmObservabilityUsage = llmObservabilityUsage
            self.llmSpansPercentage = llmSpansPercentage
            self.llmSpansUsage = llmSpansUsage
            self.logsIndexed15DayPercentage = logsIndexed15DayPercentage
            self.logsIndexed15DayUsage = logsIndexed15DayUsage
            self.logsIndexed180DayPercentage = logsIndexed180DayPercentage
            self.logsIndexed180DayUsage = logsIndexed180DayUsage
            self.logsIndexed1DayPercentage = logsIndexed1DayPercentage
            self.logsIndexed1DayUsage = logsIndexed1DayUsage
            self.logsIndexed30DayPercentage = logsIndexed30DayPercentage
            self.logsIndexed30DayUsage = logsIndexed30DayUsage
            self.logsIndexed360DayPercentage = logsIndexed360DayPercentage
            self.logsIndexed360DayUsage = logsIndexed360DayUsage
            self.logsIndexed3DayPercentage = logsIndexed3DayPercentage
            self.logsIndexed3DayUsage = logsIndexed3DayUsage
            self.logsIndexed45DayPercentage = logsIndexed45DayPercentage
            self.logsIndexed45DayUsage = logsIndexed45DayUsage
            self.logsIndexed60DayPercentage = logsIndexed60DayPercentage
            self.logsIndexed60DayUsage = logsIndexed60DayUsage
            self.logsIndexed7DayPercentage = logsIndexed7DayPercentage
            self.logsIndexed7DayUsage = logsIndexed7DayUsage
            self.logsIndexed90DayPercentage = logsIndexed90DayPercentage
            self.logsIndexed90DayUsage = logsIndexed90DayUsage
            self.logsIndexedCustomRetentionPercentage = logsIndexedCustomRetentionPercentage
            self.logsIndexedCustomRetentionUsage = logsIndexedCustomRetentionUsage
            self.mobileAppTestingPercentage = mobileAppTestingPercentage
            self.mobileAppTestingUsage = mobileAppTestingUsage
            self.ndmNetflowPercentage = ndmNetflowPercentage
            self.ndmNetflowUsage = ndmNetflowUsage
            self.networkDeviceWirelessPercentage = networkDeviceWirelessPercentage
            self.networkDeviceWirelessUsage = networkDeviceWirelessUsage
            self.npmHostPercentage = npmHostPercentage
            self.npmHostUsage = npmHostUsage
            self.obsPipelineBytesPercentage = obsPipelineBytesPercentage
            self.obsPipelineBytesUsage = obsPipelineBytesUsage
            self.obsPipelinesVcpuPercentage = obsPipelinesVcpuPercentage
            self.obsPipelinesVcpuUsage = obsPipelinesVcpuUsage
            self.onlineArchivePercentage = onlineArchivePercentage
            self.onlineArchiveUsage = onlineArchiveUsage
            self.productAnalyticsSessionPercentage = productAnalyticsSessionPercentage
            self.productAnalyticsSessionUsage = productAnalyticsSessionUsage
            self.profiledContainerPercentage = profiledContainerPercentage
            self.profiledContainerUsage = profiledContainerUsage
            self.profiledFargatePercentage = profiledFargatePercentage
            self.profiledFargateUsage = profiledFargateUsage
            self.profiledHostPercentage = profiledHostPercentage
            self.profiledHostUsage = profiledHostUsage
            self.publishedAppPercentage = publishedAppPercentage
            self.publishedAppUsage = publishedAppUsage
            self.rumBrowserMobileSessionsPercentage = rumBrowserMobileSessionsPercentage
            self.rumBrowserMobileSessionsUsage = rumBrowserMobileSessionsUsage
            self.rumIngestedPercentage = rumIngestedPercentage
            self.rumIngestedUsage = rumIngestedUsage
            self.rumInvestigatePercentage = rumInvestigatePercentage
            self.rumInvestigateUsage = rumInvestigateUsage
            self.rumReplaySessionsPercentage = rumReplaySessionsPercentage
            self.rumReplaySessionsUsage = rumReplaySessionsUsage
            self.rumSessionReplayAddOnPercentage = rumSessionReplayAddOnPercentage
            self.rumSessionReplayAddOnUsage = rumSessionReplayAddOnUsage
            self.scaFargatePercentage = scaFargatePercentage
            self.scaFargateUsage = scaFargateUsage
            self.sdsScannedBytesPercentage = sdsScannedBytesPercentage
            self.sdsScannedBytesUsage = sdsScannedBytesUsage
            self.serverlessAppsApmPercentage = serverlessAppsApmPercentage
            self.serverlessAppsApmUsage = serverlessAppsApmUsage
            self.serverlessAppsPercentage = serverlessAppsPercentage
            self.serverlessAppsUsage = serverlessAppsUsage
            self.siem12MoRetentionPercentage = siem12MoRetentionPercentage
            self.siem12MoRetentionUsage = siem12MoRetentionUsage
            self.siem6MoRetentionPercentage = siem6MoRetentionPercentage
            self.siem6MoRetentionUsage = siem6MoRetentionUsage
            self.siemAnalyzedLogsAddOnPercentage = siemAnalyzedLogsAddOnPercentage
            self.siemAnalyzedLogsAddOnUsage = siemAnalyzedLogsAddOnUsage
            self.siemIngestedBytesPercentage = siemIngestedBytesPercentage
            self.siemIngestedBytesUsage = siemIngestedBytesUsage
            self.snmpPercentage = snmpPercentage
            self.snmpUsage = snmpUsage
            self.universalServiceMonitoringPercentage = universalServiceMonitoringPercentage
            self.universalServiceMonitoringUsage = universalServiceMonitoringUsage
            self.vulnManagementHostsPercentage = vulnManagementHostsPercentage
            self.vulnManagementHostsUsage = vulnManagementHostsUsage
            self.workflowExecutionsPercentage = workflowExecutionsPercentage
            self.workflowExecutionsUsage = workflowExecutionsUsage
        }
    }
}
