public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_3
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsReplaceExperimentProtocolRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var isDurationRequiredToStart: Bool
        public var isEqualSplitEnforced: Bool
        public var isMetricLimitEnabled: Bool
        public var isMinimumDurationEnabled: Bool
        public var metricGroups: [Datadog.ExperimentsProtocolMetricGroupInput]
        public var subjectTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var analysisPlan: Datadog.ExperimentsProtocolAnalysisPlanInput?
        public var assignmentSourceDefaultProperties: [Datadog.ExperimentsPublicProtocolResponseDataAttributesAssignmentSourceDefaultPropertiesItems]?
        public var assignmentSourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var defaultDurationDays: Int64?
        public var enforcement: Datadog.ExperimentsReplaceProtocolEnforcementInput?
        public var environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var exposureSchedule: Datadog.ExperimentsProtocolExposureScheduleInput?
        public var metricLimit: Int64?
        public var migrationMetadata: JSON?
        public var minimumDurationUnit: String?
        public var minimumDurationValue: Int64?
        public var primaryMetricId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var targetingRules: [Datadog.ExperimentsProtocolTargetingRuleInput]?

        public init(
            isDurationRequiredToStart: Bool,
            isEqualSplitEnforced: Bool,
            isMetricLimitEnabled: Bool,
            isMinimumDurationEnabled: Bool,
            metricGroups: [Datadog.ExperimentsProtocolMetricGroupInput],
            subjectTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            analysisPlan: Datadog.ExperimentsProtocolAnalysisPlanInput? = nil,
            assignmentSourceDefaultProperties: [Datadog.ExperimentsPublicProtocolResponseDataAttributesAssignmentSourceDefaultPropertiesItems]? = nil,
            assignmentSourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            defaultDurationDays: Int64? = nil,
            enforcement: Datadog.ExperimentsReplaceProtocolEnforcementInput? = nil,
            environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            exposureSchedule: Datadog.ExperimentsProtocolExposureScheduleInput? = nil,
            metricLimit: Int64? = nil,
            migrationMetadata: JSON? = nil,
            minimumDurationUnit: String? = nil,
            minimumDurationValue: Int64? = nil,
            primaryMetricId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            targetingRules: [Datadog.ExperimentsProtocolTargetingRuleInput]? = nil
        ) {
            self.isDurationRequiredToStart = isDurationRequiredToStart
            self.isEqualSplitEnforced = isEqualSplitEnforced
            self.isMetricLimitEnabled = isMetricLimitEnabled
            self.isMinimumDurationEnabled = isMinimumDurationEnabled
            self.metricGroups = metricGroups
            self.subjectTypeId = subjectTypeId
            self.analysisPlan = analysisPlan
            self.assignmentSourceDefaultProperties = assignmentSourceDefaultProperties
            self.assignmentSourceId = assignmentSourceId
            self.defaultDurationDays = defaultDurationDays
            self.enforcement = enforcement
            self.environmentId = environmentId
            self.exposureSchedule = exposureSchedule
            self.metricLimit = metricLimit
            self.migrationMetadata = migrationMetadata
            self.minimumDurationUnit = minimumDurationUnit
            self.minimumDurationValue = minimumDurationValue
            self.primaryMetricId = primaryMetricId
            self.targetingRules = targetingRules
        }
    }
}
