import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageBillableSummaryKeys: Hashable, Sendable, JSON.Coded {
        public var apmFargateAverage: Datadog.UsageBillableSummaryBody?
        public var apmFargateSum: Datadog.UsageBillableSummaryBody?
        public var apmHostSum: Datadog.UsageBillableSummaryBody?
        public var apmHostTop99p: Datadog.UsageBillableSummaryBody?
        public var apmProfilerHostSum: Datadog.UsageBillableSummaryBody?
        public var apmProfilerHostTop99p: Datadog.UsageBillableSummaryBody?
        public var apmTraceSearchSum: Datadog.UsageBillableSummaryBody?
        public var applicationSecurityFargateAverage: Datadog.UsageBillableSummaryBody?
        public var applicationSecurityHostSum: Datadog.UsageBillableSummaryBody?
        public var applicationSecurityHostTop99p: Datadog.UsageBillableSummaryBody?
        public var ciPipelineIndexedSpansSum: Datadog.UsageBillableSummaryBody?
        public var ciPipelineMaximum: Datadog.UsageBillableSummaryBody?
        public var ciPipelineSum: Datadog.UsageBillableSummaryBody?
        public var ciTestIndexedSpansSum: Datadog.UsageBillableSummaryBody?
        public var ciTestingMaximum: Datadog.UsageBillableSummaryBody?
        public var ciTestingSum: Datadog.UsageBillableSummaryBody?
        public var cloudCostManagementAverage: Datadog.UsageBillableSummaryBody?
        public var cloudCostManagementSum: Datadog.UsageBillableSummaryBody?
        public var cspmContainerSum: Datadog.UsageBillableSummaryBody?
        public var cspmHostSum: Datadog.UsageBillableSummaryBody?
        public var cspmHostTop99p: Datadog.UsageBillableSummaryBody?
        public var customEventSum: Datadog.UsageBillableSummaryBody?
        public var cwsContainerSum: Datadog.UsageBillableSummaryBody?
        public var cwsHostSum: Datadog.UsageBillableSummaryBody?
        public var cwsHostTop99p: Datadog.UsageBillableSummaryBody?
        public var dbmHostSum: Datadog.UsageBillableSummaryBody?
        public var dbmHostTop99p: Datadog.UsageBillableSummaryBody?
        public var dbmNormalizedQueriesAverage: Datadog.UsageBillableSummaryBody?
        public var dbmNormalizedQueriesSum: Datadog.UsageBillableSummaryBody?
        public var errorTrackingSum: Datadog.UsageBillableSummaryBody?
        public var errorTrackingTieredSum: Datadog.UsageBillableSummaryBody?
        public var fargateContainerApmAndProfilerAverage: Datadog.UsageBillableSummaryBody?
        public var fargateContainerApmAndProfilerSum: Datadog.UsageBillableSummaryBody?
        public var fargateContainerAverage: Datadog.UsageBillableSummaryBody?
        public var fargateContainerProfilerAverage: Datadog.UsageBillableSummaryBody?
        public var fargateContainerProfilerSum: Datadog.UsageBillableSummaryBody?
        public var fargateContainerSum: Datadog.UsageBillableSummaryBody?
        public var incidentManagementMaximum: Datadog.UsageBillableSummaryBody?
        public var incidentManagementSum: Datadog.UsageBillableSummaryBody?
        public var infraAndApmHostSum: Datadog.UsageBillableSummaryBody?
        public var infraAndApmHostTop99p: Datadog.UsageBillableSummaryBody?
        public var infraContainerSum: Datadog.UsageBillableSummaryBody?
        public var infraHostSum: Datadog.UsageBillableSummaryBody?
        public var infraHostTop99p: Datadog.UsageBillableSummaryBody?
        public var ingestedSpansSum: Datadog.UsageBillableSummaryBody?
        public var ingestedTimeseriesAverage: Datadog.UsageBillableSummaryBody?
        public var ingestedTimeseriesSum: Datadog.UsageBillableSummaryBody?
        public var iotSum: Datadog.UsageBillableSummaryBody?
        public var iotTop99p: Datadog.UsageBillableSummaryBody?
        public var lambdaFunctionAverage: Datadog.UsageBillableSummaryBody?
        public var lambdaFunctionSum: Datadog.UsageBillableSummaryBody?
        public var logsForwardingSum: Datadog.UsageBillableSummaryBody?
        @Named("logs_indexed_15day_sum")
        public var logsIndexed15DaySum: Datadog.UsageBillableSummaryBody?
        @Named("logs_indexed_180day_sum")
        public var logsIndexed180DaySum: Datadog.UsageBillableSummaryBody?
        @Named("logs_indexed_1day_sum")
        public var logsIndexed1DaySum: Datadog.UsageBillableSummaryBody?
        @Named("logs_indexed_30day_sum")
        public var logsIndexed30DaySum: Datadog.UsageBillableSummaryBody?
        @Named("logs_indexed_360day_sum")
        public var logsIndexed360DaySum: Datadog.UsageBillableSummaryBody?
        @Named("logs_indexed_3day_sum")
        public var logsIndexed3DaySum: Datadog.UsageBillableSummaryBody?
        @Named("logs_indexed_45day_sum")
        public var logsIndexed45DaySum: Datadog.UsageBillableSummaryBody?
        @Named("logs_indexed_60day_sum")
        public var logsIndexed60DaySum: Datadog.UsageBillableSummaryBody?
        @Named("logs_indexed_7day_sum")
        public var logsIndexed7DaySum: Datadog.UsageBillableSummaryBody?
        @Named("logs_indexed_90day_sum")
        public var logsIndexed90DaySum: Datadog.UsageBillableSummaryBody?
        public var logsIndexedCustomRetentionSum: Datadog.UsageBillableSummaryBody?
        public var logsIndexedSum: Datadog.UsageBillableSummaryBody?
        public var logsIngestedSum: Datadog.UsageBillableSummaryBody?
        public var networkDeviceSum: Datadog.UsageBillableSummaryBody?
        public var networkDeviceTop99p: Datadog.UsageBillableSummaryBody?
        public var npmFlowSum: Datadog.UsageBillableSummaryBody?
        public var npmHostSum: Datadog.UsageBillableSummaryBody?
        public var npmHostTop99p: Datadog.UsageBillableSummaryBody?
        public var observabilityPipelineSum: Datadog.UsageBillableSummaryBody?
        public var onlineArchiveSum: Datadog.UsageBillableSummaryBody?
        public var profContainerSum: Datadog.UsageBillableSummaryBody?
        public var profHostSum: Datadog.UsageBillableSummaryBody?
        public var profHostTop99p: Datadog.UsageBillableSummaryBody?
        public var rumLiteSum: Datadog.UsageBillableSummaryBody?
        public var rumReplaySum: Datadog.UsageBillableSummaryBody?
        public var rumSum: Datadog.UsageBillableSummaryBody?
        public var rumUnitsSum: Datadog.UsageBillableSummaryBody?
        public var sensitiveDataScannerSum: Datadog.UsageBillableSummaryBody?
        public var serverlessApmSum: Datadog.UsageBillableSummaryBody?
        public var serverlessInfraAverage: Datadog.UsageBillableSummaryBody?
        public var serverlessInfraSum: Datadog.UsageBillableSummaryBody?
        public var serverlessInvocationSum: Datadog.UsageBillableSummaryBody?
        public var siemSum: Datadog.UsageBillableSummaryBody?
        public var standardTimeseriesAverage: Datadog.UsageBillableSummaryBody?
        public var syntheticsApiTestsSum: Datadog.UsageBillableSummaryBody?
        public var syntheticsAppTestingMaximum: Datadog.UsageBillableSummaryBody?
        public var syntheticsBrowserChecksSum: Datadog.UsageBillableSummaryBody?
        public var timeseriesAverage: Datadog.UsageBillableSummaryBody?
        public var timeseriesSum: Datadog.UsageBillableSummaryBody?

        @inline(never)
        public init(
            apmFargateAverage: Datadog.UsageBillableSummaryBody? = nil,
            apmFargateSum: Datadog.UsageBillableSummaryBody? = nil,
            apmHostSum: Datadog.UsageBillableSummaryBody? = nil,
            apmHostTop99p: Datadog.UsageBillableSummaryBody? = nil,
            apmProfilerHostSum: Datadog.UsageBillableSummaryBody? = nil,
            apmProfilerHostTop99p: Datadog.UsageBillableSummaryBody? = nil,
            apmTraceSearchSum: Datadog.UsageBillableSummaryBody? = nil,
            applicationSecurityFargateAverage: Datadog.UsageBillableSummaryBody? = nil,
            applicationSecurityHostSum: Datadog.UsageBillableSummaryBody? = nil,
            applicationSecurityHostTop99p: Datadog.UsageBillableSummaryBody? = nil,
            ciPipelineIndexedSpansSum: Datadog.UsageBillableSummaryBody? = nil,
            ciPipelineMaximum: Datadog.UsageBillableSummaryBody? = nil,
            ciPipelineSum: Datadog.UsageBillableSummaryBody? = nil,
            ciTestIndexedSpansSum: Datadog.UsageBillableSummaryBody? = nil,
            ciTestingMaximum: Datadog.UsageBillableSummaryBody? = nil,
            ciTestingSum: Datadog.UsageBillableSummaryBody? = nil,
            cloudCostManagementAverage: Datadog.UsageBillableSummaryBody? = nil,
            cloudCostManagementSum: Datadog.UsageBillableSummaryBody? = nil,
            cspmContainerSum: Datadog.UsageBillableSummaryBody? = nil,
            cspmHostSum: Datadog.UsageBillableSummaryBody? = nil,
            cspmHostTop99p: Datadog.UsageBillableSummaryBody? = nil,
            customEventSum: Datadog.UsageBillableSummaryBody? = nil,
            cwsContainerSum: Datadog.UsageBillableSummaryBody? = nil,
            cwsHostSum: Datadog.UsageBillableSummaryBody? = nil,
            cwsHostTop99p: Datadog.UsageBillableSummaryBody? = nil,
            dbmHostSum: Datadog.UsageBillableSummaryBody? = nil,
            dbmHostTop99p: Datadog.UsageBillableSummaryBody? = nil,
            dbmNormalizedQueriesAverage: Datadog.UsageBillableSummaryBody? = nil,
            dbmNormalizedQueriesSum: Datadog.UsageBillableSummaryBody? = nil,
            errorTrackingSum: Datadog.UsageBillableSummaryBody? = nil,
            errorTrackingTieredSum: Datadog.UsageBillableSummaryBody? = nil,
            fargateContainerApmAndProfilerAverage: Datadog.UsageBillableSummaryBody? = nil,
            fargateContainerApmAndProfilerSum: Datadog.UsageBillableSummaryBody? = nil,
            fargateContainerAverage: Datadog.UsageBillableSummaryBody? = nil,
            fargateContainerProfilerAverage: Datadog.UsageBillableSummaryBody? = nil,
            fargateContainerProfilerSum: Datadog.UsageBillableSummaryBody? = nil,
            fargateContainerSum: Datadog.UsageBillableSummaryBody? = nil,
            incidentManagementMaximum: Datadog.UsageBillableSummaryBody? = nil,
            incidentManagementSum: Datadog.UsageBillableSummaryBody? = nil,
            infraAndApmHostSum: Datadog.UsageBillableSummaryBody? = nil,
            infraAndApmHostTop99p: Datadog.UsageBillableSummaryBody? = nil,
            infraContainerSum: Datadog.UsageBillableSummaryBody? = nil,
            infraHostSum: Datadog.UsageBillableSummaryBody? = nil,
            infraHostTop99p: Datadog.UsageBillableSummaryBody? = nil,
            ingestedSpansSum: Datadog.UsageBillableSummaryBody? = nil,
            ingestedTimeseriesAverage: Datadog.UsageBillableSummaryBody? = nil,
            ingestedTimeseriesSum: Datadog.UsageBillableSummaryBody? = nil,
            iotSum: Datadog.UsageBillableSummaryBody? = nil,
            iotTop99p: Datadog.UsageBillableSummaryBody? = nil,
            lambdaFunctionAverage: Datadog.UsageBillableSummaryBody? = nil,
            lambdaFunctionSum: Datadog.UsageBillableSummaryBody? = nil,
            logsForwardingSum: Datadog.UsageBillableSummaryBody? = nil,
            logsIndexed15DaySum: Datadog.UsageBillableSummaryBody? = nil,
            logsIndexed180DaySum: Datadog.UsageBillableSummaryBody? = nil,
            logsIndexed1DaySum: Datadog.UsageBillableSummaryBody? = nil,
            logsIndexed30DaySum: Datadog.UsageBillableSummaryBody? = nil,
            logsIndexed360DaySum: Datadog.UsageBillableSummaryBody? = nil,
            logsIndexed3DaySum: Datadog.UsageBillableSummaryBody? = nil,
            logsIndexed45DaySum: Datadog.UsageBillableSummaryBody? = nil,
            logsIndexed60DaySum: Datadog.UsageBillableSummaryBody? = nil,
            logsIndexed7DaySum: Datadog.UsageBillableSummaryBody? = nil,
            logsIndexed90DaySum: Datadog.UsageBillableSummaryBody? = nil,
            logsIndexedCustomRetentionSum: Datadog.UsageBillableSummaryBody? = nil,
            logsIndexedSum: Datadog.UsageBillableSummaryBody? = nil,
            logsIngestedSum: Datadog.UsageBillableSummaryBody? = nil,
            networkDeviceSum: Datadog.UsageBillableSummaryBody? = nil,
            networkDeviceTop99p: Datadog.UsageBillableSummaryBody? = nil,
            npmFlowSum: Datadog.UsageBillableSummaryBody? = nil,
            npmHostSum: Datadog.UsageBillableSummaryBody? = nil,
            npmHostTop99p: Datadog.UsageBillableSummaryBody? = nil,
            observabilityPipelineSum: Datadog.UsageBillableSummaryBody? = nil,
            onlineArchiveSum: Datadog.UsageBillableSummaryBody? = nil,
            profContainerSum: Datadog.UsageBillableSummaryBody? = nil,
            profHostSum: Datadog.UsageBillableSummaryBody? = nil,
            profHostTop99p: Datadog.UsageBillableSummaryBody? = nil,
            rumLiteSum: Datadog.UsageBillableSummaryBody? = nil,
            rumReplaySum: Datadog.UsageBillableSummaryBody? = nil,
            rumSum: Datadog.UsageBillableSummaryBody? = nil,
            rumUnitsSum: Datadog.UsageBillableSummaryBody? = nil,
            sensitiveDataScannerSum: Datadog.UsageBillableSummaryBody? = nil,
            serverlessApmSum: Datadog.UsageBillableSummaryBody? = nil,
            serverlessInfraAverage: Datadog.UsageBillableSummaryBody? = nil,
            serverlessInfraSum: Datadog.UsageBillableSummaryBody? = nil,
            serverlessInvocationSum: Datadog.UsageBillableSummaryBody? = nil,
            siemSum: Datadog.UsageBillableSummaryBody? = nil,
            standardTimeseriesAverage: Datadog.UsageBillableSummaryBody? = nil,
            syntheticsApiTestsSum: Datadog.UsageBillableSummaryBody? = nil,
            syntheticsAppTestingMaximum: Datadog.UsageBillableSummaryBody? = nil,
            syntheticsBrowserChecksSum: Datadog.UsageBillableSummaryBody? = nil,
            timeseriesAverage: Datadog.UsageBillableSummaryBody? = nil,
            timeseriesSum: Datadog.UsageBillableSummaryBody? = nil
        ) {
            self.apmFargateAverage = apmFargateAverage
            self.apmFargateSum = apmFargateSum
            self.apmHostSum = apmHostSum
            self.apmHostTop99p = apmHostTop99p
            self.apmProfilerHostSum = apmProfilerHostSum
            self.apmProfilerHostTop99p = apmProfilerHostTop99p
            self.apmTraceSearchSum = apmTraceSearchSum
            self.applicationSecurityFargateAverage = applicationSecurityFargateAverage
            self.applicationSecurityHostSum = applicationSecurityHostSum
            self.applicationSecurityHostTop99p = applicationSecurityHostTop99p
            self.ciPipelineIndexedSpansSum = ciPipelineIndexedSpansSum
            self.ciPipelineMaximum = ciPipelineMaximum
            self.ciPipelineSum = ciPipelineSum
            self.ciTestIndexedSpansSum = ciTestIndexedSpansSum
            self.ciTestingMaximum = ciTestingMaximum
            self.ciTestingSum = ciTestingSum
            self.cloudCostManagementAverage = cloudCostManagementAverage
            self.cloudCostManagementSum = cloudCostManagementSum
            self.cspmContainerSum = cspmContainerSum
            self.cspmHostSum = cspmHostSum
            self.cspmHostTop99p = cspmHostTop99p
            self.customEventSum = customEventSum
            self.cwsContainerSum = cwsContainerSum
            self.cwsHostSum = cwsHostSum
            self.cwsHostTop99p = cwsHostTop99p
            self.dbmHostSum = dbmHostSum
            self.dbmHostTop99p = dbmHostTop99p
            self.dbmNormalizedQueriesAverage = dbmNormalizedQueriesAverage
            self.dbmNormalizedQueriesSum = dbmNormalizedQueriesSum
            self.errorTrackingSum = errorTrackingSum
            self.errorTrackingTieredSum = errorTrackingTieredSum
            self.fargateContainerApmAndProfilerAverage = fargateContainerApmAndProfilerAverage
            self.fargateContainerApmAndProfilerSum = fargateContainerApmAndProfilerSum
            self.fargateContainerAverage = fargateContainerAverage
            self.fargateContainerProfilerAverage = fargateContainerProfilerAverage
            self.fargateContainerProfilerSum = fargateContainerProfilerSum
            self.fargateContainerSum = fargateContainerSum
            self.incidentManagementMaximum = incidentManagementMaximum
            self.incidentManagementSum = incidentManagementSum
            self.infraAndApmHostSum = infraAndApmHostSum
            self.infraAndApmHostTop99p = infraAndApmHostTop99p
            self.infraContainerSum = infraContainerSum
            self.infraHostSum = infraHostSum
            self.infraHostTop99p = infraHostTop99p
            self.ingestedSpansSum = ingestedSpansSum
            self.ingestedTimeseriesAverage = ingestedTimeseriesAverage
            self.ingestedTimeseriesSum = ingestedTimeseriesSum
            self.iotSum = iotSum
            self.iotTop99p = iotTop99p
            self.lambdaFunctionAverage = lambdaFunctionAverage
            self.lambdaFunctionSum = lambdaFunctionSum
            self.logsForwardingSum = logsForwardingSum
            self.logsIndexed15DaySum = logsIndexed15DaySum
            self.logsIndexed180DaySum = logsIndexed180DaySum
            self.logsIndexed1DaySum = logsIndexed1DaySum
            self.logsIndexed30DaySum = logsIndexed30DaySum
            self.logsIndexed360DaySum = logsIndexed360DaySum
            self.logsIndexed3DaySum = logsIndexed3DaySum
            self.logsIndexed45DaySum = logsIndexed45DaySum
            self.logsIndexed60DaySum = logsIndexed60DaySum
            self.logsIndexed7DaySum = logsIndexed7DaySum
            self.logsIndexed90DaySum = logsIndexed90DaySum
            self.logsIndexedCustomRetentionSum = logsIndexedCustomRetentionSum
            self.logsIndexedSum = logsIndexedSum
            self.logsIngestedSum = logsIngestedSum
            self.networkDeviceSum = networkDeviceSum
            self.networkDeviceTop99p = networkDeviceTop99p
            self.npmFlowSum = npmFlowSum
            self.npmHostSum = npmHostSum
            self.npmHostTop99p = npmHostTop99p
            self.observabilityPipelineSum = observabilityPipelineSum
            self.onlineArchiveSum = onlineArchiveSum
            self.profContainerSum = profContainerSum
            self.profHostSum = profHostSum
            self.profHostTop99p = profHostTop99p
            self.rumLiteSum = rumLiteSum
            self.rumReplaySum = rumReplaySum
            self.rumSum = rumSum
            self.rumUnitsSum = rumUnitsSum
            self.sensitiveDataScannerSum = sensitiveDataScannerSum
            self.serverlessApmSum = serverlessApmSum
            self.serverlessInfraAverage = serverlessInfraAverage
            self.serverlessInfraSum = serverlessInfraSum
            self.serverlessInvocationSum = serverlessInvocationSum
            self.siemSum = siemSum
            self.standardTimeseriesAverage = standardTimeseriesAverage
            self.syntheticsApiTestsSum = syntheticsApiTestsSum
            self.syntheticsAppTestingMaximum = syntheticsAppTestingMaximum
            self.syntheticsBrowserChecksSum = syntheticsBrowserChecksSum
            self.timeseriesAverage = timeseriesAverage
            self.timeseriesSum = timeseriesSum
        }
    }
}
