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
    public struct ExperimentsCreateManagedHoldoutV2RequestAttributes: Hashable, Sendable, JSON.Coded {
        public var analysisEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var analysisStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var decisionMetrics: [Datadog.ExperimentsCreateExperimentV2RequestDataAttributesDecisionMetricsItems]
        public var experimentInclusionEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var experimentInclusionStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var holdoutType: Datadog.ExperimentsCreateManagedHoldoutV2RequestAttributes.HoldoutType
        public var name: String
        public var subjectTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var trafficAllocation: Double
        public var analysisPlan: Datadog.ExperimentsHoldoutAnalysisPlanV2Attributes?
        public var coveredExperimentIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var exposureSqlModelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var splitByProperties: [Datadog.ExperimentsCreateExperimentV2RequestDataAttributesSplitByPropertiesItems]?
        public var usesDatadogFeatureFlags: Bool?

        public init(
            analysisEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            analysisStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            decisionMetrics: [Datadog.ExperimentsCreateExperimentV2RequestDataAttributesDecisionMetricsItems],
            experimentInclusionEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            experimentInclusionStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            holdoutType: Datadog.ExperimentsCreateManagedHoldoutV2RequestAttributes.HoldoutType,
            name: String,
            subjectTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            trafficAllocation: Double,
            analysisPlan: Datadog.ExperimentsHoldoutAnalysisPlanV2Attributes? = nil,
            coveredExperimentIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            exposureSqlModelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            splitByProperties: [Datadog.ExperimentsCreateExperimentV2RequestDataAttributesSplitByPropertiesItems]? = nil,
            usesDatadogFeatureFlags: Bool? = nil
        ) {
            self.analysisEnd = analysisEnd
            self.analysisStart = analysisStart
            self.decisionMetrics = decisionMetrics
            self.experimentInclusionEnd = experimentInclusionEnd
            self.experimentInclusionStart = experimentInclusionStart
            self.holdoutType = holdoutType
            self.name = name
            self.subjectTypeId = subjectTypeId
            self.trafficAllocation = trafficAllocation
            self.analysisPlan = analysisPlan
            self.coveredExperimentIds = coveredExperimentIds
            self.exposureSqlModelId = exposureSqlModelId
            self.splitByProperties = splitByProperties
            self.usesDatadogFeatureFlags = usesDatadogFeatureFlags
        }
    }
}

extension Datadog.ExperimentsCreateManagedHoldoutV2RequestAttributes.HoldoutType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GLOBAL": .global
            case "SELECTIVE": .selective
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "GLOBAL"
        case .selective: "SELECTIVE"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsCreateManagedHoldoutV2RequestAttributes {
    public enum HoldoutType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case selective
        case other(String)
    }
}
