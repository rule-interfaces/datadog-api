public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_3
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsCreateExternalHoldoutV2RequestAttributes: Hashable, Sendable, JSON.Coded {
        public var analysisEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var analysisStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var decisionMetrics: [Datadog.ExperimentsCreateExperimentV2RequestDataAttributesDecisionMetricsItems]
        public var experimentInclusionEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var experimentInclusionStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var exposureSqlModelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var key: String
        public var name: String
        public var statusQuoWeight: Double
        public var subjectTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var trafficAllocation: Double
        public var usesDatadogFeatureFlags: Bool
        public var analysisPlan: Datadog.ExperimentsHoldoutAnalysisPlanV2Attributes?
        public var coveredExperimentIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var splitByProperties: [Datadog.ExperimentsCreateExperimentV2RequestDataAttributesSplitByPropertiesItems]?

        public init(
            analysisEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            analysisStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            decisionMetrics: [Datadog.ExperimentsCreateExperimentV2RequestDataAttributesDecisionMetricsItems],
            experimentInclusionEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            experimentInclusionStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            exposureSqlModelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            key: String,
            name: String,
            statusQuoWeight: Double,
            subjectTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            trafficAllocation: Double,
            usesDatadogFeatureFlags: Bool,
            analysisPlan: Datadog.ExperimentsHoldoutAnalysisPlanV2Attributes? = nil,
            coveredExperimentIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            splitByProperties: [Datadog.ExperimentsCreateExperimentV2RequestDataAttributesSplitByPropertiesItems]? = nil
        ) {
            self.analysisEnd = analysisEnd
            self.analysisStart = analysisStart
            self.decisionMetrics = decisionMetrics
            self.experimentInclusionEnd = experimentInclusionEnd
            self.experimentInclusionStart = experimentInclusionStart
            self.exposureSqlModelId = exposureSqlModelId
            self.key = key
            self.name = name
            self.statusQuoWeight = statusQuoWeight
            self.subjectTypeId = subjectTypeId
            self.trafficAllocation = trafficAllocation
            self.usesDatadogFeatureFlags = usesDatadogFeatureFlags
            self.analysisPlan = analysisPlan
            self.coveredExperimentIds = coveredExperimentIds
            self.splitByProperties = splitByProperties
        }
    }
}
