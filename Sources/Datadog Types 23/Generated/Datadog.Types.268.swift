public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_17
public import Datadog_Types_20
public import Datadog_Types_3
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsPatchExperimentV2ResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var assignmentsEndDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var assignmentsStartDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var concludedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var conclusion: Datadog.ExperimentsPatchExperimentV2ResponseDataAttributesConclusion?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var datadogFlagConfiguration: Datadog.ExperimentsPatchExperimentV2ResponseDataAttributesDatadogFlagConfiguration?
        public var decisionMetrics: [Datadog.ExperimentsCreateExperimentV2RequestDataAttributesDecisionMetricsItems]?
        public var decisionVariantKey: String?
        public var eventsEndDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var eventsStartDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var experimentType: String?
        public var holdoutIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var hypothesis: String?
        public var migrationMetadata: JSON?
        public var name: String?
        public var pipelineTableSuffix: String?
        public var protocolId: String?
        public var relatedLinks: [Datadog.ExperimentsCreateExperimentV2RequestDataAttributesRelatedLinksItems]?
        public var resultsLastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var splitByProperties: [Datadog.ExperimentsExperimentV2DTODataAttributesSplitByPropertiesItems]?
        public var status: Datadog.ExperimentsPatchExperimentV2ResponseDataAttributes.Status?
        public var structuredMetadata: [Datadog.ExperimentsStructuredMetadataResponse]?
        public var subjectTypeId: String?
        public var summary: String?
        public var tags: [String]?
        public var teams: [String]?
        public var trafficExposure: Datadog.ExperimentsPatchExperimentV2ResponseDataAttributesTrafficExposure?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var variants: [Datadog.ExperimentsExperimentV2DTODataAttributesVariantsItems]?
        public var warehouseExposureConfiguration: Datadog.ExperimentsPatchExperimentV2ResponseDataAttributesWarehouseExposureConfiguration?

        @inline(never)
        public init(
            assignmentsEndDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            assignmentsStartDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            concludedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            conclusion: Datadog.ExperimentsPatchExperimentV2ResponseDataAttributesConclusion? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            datadogFlagConfiguration: Datadog.ExperimentsPatchExperimentV2ResponseDataAttributesDatadogFlagConfiguration? = nil,
            decisionMetrics: [Datadog.ExperimentsCreateExperimentV2RequestDataAttributesDecisionMetricsItems]? = nil,
            decisionVariantKey: String? = nil,
            eventsEndDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            eventsStartDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            experimentType: String? = nil,
            holdoutIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            hypothesis: String? = nil,
            migrationMetadata: JSON? = nil,
            name: String? = nil,
            pipelineTableSuffix: String? = nil,
            protocolId: String? = nil,
            relatedLinks: [Datadog.ExperimentsCreateExperimentV2RequestDataAttributesRelatedLinksItems]? = nil,
            resultsLastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            splitByProperties: [Datadog.ExperimentsExperimentV2DTODataAttributesSplitByPropertiesItems]? = nil,
            status: Datadog.ExperimentsPatchExperimentV2ResponseDataAttributes.Status? = nil,
            structuredMetadata: [Datadog.ExperimentsStructuredMetadataResponse]? = nil,
            subjectTypeId: String? = nil,
            summary: String? = nil,
            tags: [String]? = nil,
            teams: [String]? = nil,
            trafficExposure: Datadog.ExperimentsPatchExperimentV2ResponseDataAttributesTrafficExposure? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            variants: [Datadog.ExperimentsExperimentV2DTODataAttributesVariantsItems]? = nil,
            warehouseExposureConfiguration: Datadog.ExperimentsPatchExperimentV2ResponseDataAttributesWarehouseExposureConfiguration? = nil
        ) {
            self.assignmentsEndDate = assignmentsEndDate
            self.assignmentsStartDate = assignmentsStartDate
            self.concludedAt = concludedAt
            self.conclusion = conclusion
            self.createdAt = createdAt
            self.datadogFlagConfiguration = datadogFlagConfiguration
            self.decisionMetrics = decisionMetrics
            self.decisionVariantKey = decisionVariantKey
            self.eventsEndDate = eventsEndDate
            self.eventsStartDate = eventsStartDate
            self.experimentType = experimentType
            self.holdoutIds = holdoutIds
            self.hypothesis = hypothesis
            self.migrationMetadata = migrationMetadata
            self.name = name
            self.pipelineTableSuffix = pipelineTableSuffix
            self.protocolId = protocolId
            self.relatedLinks = relatedLinks
            self.resultsLastUpdated = resultsLastUpdated
            self.splitByProperties = splitByProperties
            self.status = status
            self.structuredMetadata = structuredMetadata
            self.subjectTypeId = subjectTypeId
            self.summary = summary
            self.tags = tags
            self.teams = teams
            self.trafficExposure = trafficExposure
            self.updatedAt = updatedAt
            self.variants = variants
            self.warehouseExposureConfiguration = warehouseExposureConfiguration
        }
    }
}

extension Datadog.ExperimentsPatchExperimentV2ResponseDataAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DRAFT": .draft
            case "SCHEDULED": .scheduled
            case "IN_PROGRESS": .inProgress
            case "READY_FOR_DECISION": .readyForDecision
            case "DECISION_MADE": .decisionMade
            case "CANCELLED": .cancelled
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "DRAFT"
        case .scheduled: "SCHEDULED"
        case .inProgress: "IN_PROGRESS"
        case .readyForDecision: "READY_FOR_DECISION"
        case .decisionMade: "DECISION_MADE"
        case .cancelled: "CANCELLED"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsPatchExperimentV2ResponseDataAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case scheduled
        case inProgress
        case readyForDecision
        case decisionMade
        case cancelled
        case unknown
        case other(String)
    }
}
