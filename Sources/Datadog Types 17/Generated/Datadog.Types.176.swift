public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_3
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsPublicProtocolResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var isDurationRequiredToStart: Bool
        public var isEqualSplitEnforced: Bool
        public var isMetricLimitEnabled: Bool
        public var isMinimumDurationEnabled: Bool
        public var metricGroups: [Datadog.ExperimentsPublicProtocolResponseDataAttributesMetricGroupsItems]
        public var name: String
        public var status: Datadog.ExperimentsPublicProtocolResponseDataAttributes.Status
        public var updatedAt: String
        public var analysisPlan: Datadog.ExperimentsPublicProtocolResponseDataAttributesAnalysisPlan?
        public var archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var assignmentSourceDefaultProperties: [Datadog.ExperimentsPublicProtocolResponseDataAttributesAssignmentSourceDefaultPropertiesItems]?
        public var assignmentSourceId: String?
        public var defaultDurationDays: Int64?
        public var description: String?
        public var enforcement: Datadog.ExperimentsPublicProtocolResponseDataAttributesEnforcement?
        public var environmentId: String?
        public var experimentCount: Int64?
        public var exposureSchedule: Datadog.ExperimentsPublicProtocolResponseDataAttributesExposureSchedule?
        public var metricLimit: Int64?
        public var migrationMetadata: JSON?
        public var minimumDurationUnit: String?
        public var minimumDurationValue: Int64?
        public var primaryMetric: Datadog.ExperimentsPublicProtocolResponseDataAttributesSubjectType?
        public var primaryMetricId: String?
        public var publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var subjectType: Datadog.ExperimentsPublicProtocolResponseDataAttributesSubjectType?
        public var subjectTypeId: String?
        public var targetingRules: [Datadog.ExperimentsPublicProtocolResponseDataAttributesTargetingRulesItems]?

        @inline(never)
        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            isDurationRequiredToStart: Bool,
            isEqualSplitEnforced: Bool,
            isMetricLimitEnabled: Bool,
            isMinimumDurationEnabled: Bool,
            metricGroups: [Datadog.ExperimentsPublicProtocolResponseDataAttributesMetricGroupsItems],
            name: String,
            status: Datadog.ExperimentsPublicProtocolResponseDataAttributes.Status,
            updatedAt: String,
            analysisPlan: Datadog.ExperimentsPublicProtocolResponseDataAttributesAnalysisPlan? = nil,
            archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            assignmentSourceDefaultProperties: [Datadog.ExperimentsPublicProtocolResponseDataAttributesAssignmentSourceDefaultPropertiesItems]? = nil,
            assignmentSourceId: String? = nil,
            defaultDurationDays: Int64? = nil,
            description: String? = nil,
            enforcement: Datadog.ExperimentsPublicProtocolResponseDataAttributesEnforcement? = nil,
            environmentId: String? = nil,
            experimentCount: Int64? = nil,
            exposureSchedule: Datadog.ExperimentsPublicProtocolResponseDataAttributesExposureSchedule? = nil,
            metricLimit: Int64? = nil,
            migrationMetadata: JSON? = nil,
            minimumDurationUnit: String? = nil,
            minimumDurationValue: Int64? = nil,
            primaryMetric: Datadog.ExperimentsPublicProtocolResponseDataAttributesSubjectType? = nil,
            primaryMetricId: String? = nil,
            publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            subjectType: Datadog.ExperimentsPublicProtocolResponseDataAttributesSubjectType? = nil,
            subjectTypeId: String? = nil,
            targetingRules: [Datadog.ExperimentsPublicProtocolResponseDataAttributesTargetingRulesItems]? = nil
        ) {
            self.createdAt = createdAt
            self.isDurationRequiredToStart = isDurationRequiredToStart
            self.isEqualSplitEnforced = isEqualSplitEnforced
            self.isMetricLimitEnabled = isMetricLimitEnabled
            self.isMinimumDurationEnabled = isMinimumDurationEnabled
            self.metricGroups = metricGroups
            self.name = name
            self.status = status
            self.updatedAt = updatedAt
            self.analysisPlan = analysisPlan
            self.archivedAt = archivedAt
            self.assignmentSourceDefaultProperties = assignmentSourceDefaultProperties
            self.assignmentSourceId = assignmentSourceId
            self.defaultDurationDays = defaultDurationDays
            self.description = description
            self.enforcement = enforcement
            self.environmentId = environmentId
            self.experimentCount = experimentCount
            self.exposureSchedule = exposureSchedule
            self.metricLimit = metricLimit
            self.migrationMetadata = migrationMetadata
            self.minimumDurationUnit = minimumDurationUnit
            self.minimumDurationValue = minimumDurationValue
            self.primaryMetric = primaryMetric
            self.primaryMetricId = primaryMetricId
            self.publishedAt = publishedAt
            self.subjectType = subjectType
            self.subjectTypeId = subjectTypeId
            self.targetingRules = targetingRules
        }
    }
}

extension Datadog.ExperimentsPublicProtocolResponseDataAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DRAFT": .draft
            case "PUBLISHED": .published
            case "ARCHIVED": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "DRAFT"
        case .published: "PUBLISHED"
        case .archived: "ARCHIVED"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsPublicProtocolResponseDataAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case published
        case archived
        case other(String)
    }
}
