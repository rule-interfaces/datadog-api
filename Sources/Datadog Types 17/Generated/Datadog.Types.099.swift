public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsPatchExperimentProtocolRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var analysisPlan: Datadog.ExperimentsPatchProtocolAnalysisPlanInput?
        public var assignmentSourceDefaultProperties: [Datadog.ExperimentsPublicProtocolResponseDataAttributesAssignmentSourceDefaultPropertiesItems]?
        public var assignmentSourceId: String?
        public var defaultDurationDays: Int64?
        public var description: String?
        public var enforcement: Datadog.ExperimentsPatchProtocolEnforcementInput?
        public var environmentId: String?
        public var exposureSchedule: Datadog.ExperimentsPatchProtocolExposureScheduleInput?
        public var isDurationRequiredToStart: Bool?
        public var isEqualSplitEnforced: Bool?
        public var isMetricLimitEnabled: Bool?
        public var isMinimumDurationEnabled: Bool?
        public var metricGroups: [Datadog.ExperimentsProtocolMetricGroupInput]?
        public var metricLimit: Int64?
        public var migrationMetadata: JSON?
        public var minimumDurationUnit: String?
        public var minimumDurationValue: Int64?
        public var name: String?
        public var primaryMetricId: String?
        public var subjectTypeId: String?
        public var targetingRules: [Datadog.ExperimentsProtocolTargetingRuleInput]?

        @inline(never)
        public init(
            analysisPlan: Datadog.ExperimentsPatchProtocolAnalysisPlanInput? = nil,
            assignmentSourceDefaultProperties: [Datadog.ExperimentsPublicProtocolResponseDataAttributesAssignmentSourceDefaultPropertiesItems]? = nil,
            assignmentSourceId: String? = nil,
            defaultDurationDays: Int64? = nil,
            description: String? = nil,
            enforcement: Datadog.ExperimentsPatchProtocolEnforcementInput? = nil,
            environmentId: String? = nil,
            exposureSchedule: Datadog.ExperimentsPatchProtocolExposureScheduleInput? = nil,
            isDurationRequiredToStart: Bool? = nil,
            isEqualSplitEnforced: Bool? = nil,
            isMetricLimitEnabled: Bool? = nil,
            isMinimumDurationEnabled: Bool? = nil,
            metricGroups: [Datadog.ExperimentsProtocolMetricGroupInput]? = nil,
            metricLimit: Int64? = nil,
            migrationMetadata: JSON? = nil,
            minimumDurationUnit: String? = nil,
            minimumDurationValue: Int64? = nil,
            name: String? = nil,
            primaryMetricId: String? = nil,
            subjectTypeId: String? = nil,
            targetingRules: [Datadog.ExperimentsProtocolTargetingRuleInput]? = nil
        ) {
            self.analysisPlan = analysisPlan
            self.assignmentSourceDefaultProperties = assignmentSourceDefaultProperties
            self.assignmentSourceId = assignmentSourceId
            self.defaultDurationDays = defaultDurationDays
            self.description = description
            self.enforcement = enforcement
            self.environmentId = environmentId
            self.exposureSchedule = exposureSchedule
            self.isDurationRequiredToStart = isDurationRequiredToStart
            self.isEqualSplitEnforced = isEqualSplitEnforced
            self.isMetricLimitEnabled = isMetricLimitEnabled
            self.isMinimumDurationEnabled = isMinimumDurationEnabled
            self.metricGroups = metricGroups
            self.metricLimit = metricLimit
            self.migrationMetadata = migrationMetadata
            self.minimumDurationUnit = minimumDurationUnit
            self.minimumDurationValue = minimumDurationValue
            self.name = name
            self.primaryMetricId = primaryMetricId
            self.subjectTypeId = subjectTypeId
            self.targetingRules = targetingRules
        }
    }
}
