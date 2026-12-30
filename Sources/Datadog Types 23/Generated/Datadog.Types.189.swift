public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_16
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
    public struct ExperimentsCreateExperimentV2RequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var assignmentsEndDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var assignmentsStartDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var datadogFlagConfiguration: Datadog.ExperimentsCreateExperimentV2RequestDataAttributesDatadogFlagConfiguration?
        public var decisionMetrics: [Datadog.ExperimentsCreateExperimentV2RequestDataAttributesDecisionMetricsItems]?
        public var eventsEndDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var eventsStartDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var hypothesis: String?
        public var migrationMetadata: JSON?
        public var protocolId: String?
        public var relatedLinks: [Datadog.ExperimentsCreateExperimentV2RequestDataAttributesRelatedLinksItems]?
        public var splitByProperties: [Datadog.ExperimentsCreateExperimentV2RequestDataAttributesSplitByPropertiesItems]?
        public var structuredMetadata: [Datadog.ExperimentsCreateExperimentV2RequestDataAttributesStructuredMetadataItems]?
        public var subjectTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var summary: String?
        public var tags: [String]?
        public var teams: [String]?
        public var trafficExposure: Datadog.ExperimentsPatchExperimentV2ResponseDataAttributesTrafficExposure?
        public var variants: [Datadog.ExperimentsCreateExperimentV2RequestDataAttributesVariantsItems]?
        public var warehouseExposureConfiguration: Datadog.ExperimentsCreateExperimentV2RequestDataAttributesWarehouseExposureConfiguration?

        public init(
            name: String,
            assignmentsEndDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            assignmentsStartDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            datadogFlagConfiguration: Datadog.ExperimentsCreateExperimentV2RequestDataAttributesDatadogFlagConfiguration? = nil,
            decisionMetrics: [Datadog.ExperimentsCreateExperimentV2RequestDataAttributesDecisionMetricsItems]? = nil,
            eventsEndDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            eventsStartDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hypothesis: String? = nil,
            migrationMetadata: JSON? = nil,
            protocolId: String? = nil,
            relatedLinks: [Datadog.ExperimentsCreateExperimentV2RequestDataAttributesRelatedLinksItems]? = nil,
            splitByProperties: [Datadog.ExperimentsCreateExperimentV2RequestDataAttributesSplitByPropertiesItems]? = nil,
            structuredMetadata: [Datadog.ExperimentsCreateExperimentV2RequestDataAttributesStructuredMetadataItems]? = nil,
            subjectTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            summary: String? = nil,
            tags: [String]? = nil,
            teams: [String]? = nil,
            trafficExposure: Datadog.ExperimentsPatchExperimentV2ResponseDataAttributesTrafficExposure? = nil,
            variants: [Datadog.ExperimentsCreateExperimentV2RequestDataAttributesVariantsItems]? = nil,
            warehouseExposureConfiguration: Datadog.ExperimentsCreateExperimentV2RequestDataAttributesWarehouseExposureConfiguration? = nil
        ) {
            self.name = name
            self.assignmentsEndDate = assignmentsEndDate
            self.assignmentsStartDate = assignmentsStartDate
            self.datadogFlagConfiguration = datadogFlagConfiguration
            self.decisionMetrics = decisionMetrics
            self.eventsEndDate = eventsEndDate
            self.eventsStartDate = eventsStartDate
            self.hypothesis = hypothesis
            self.migrationMetadata = migrationMetadata
            self.protocolId = protocolId
            self.relatedLinks = relatedLinks
            self.splitByProperties = splitByProperties
            self.structuredMetadata = structuredMetadata
            self.subjectTypeId = subjectTypeId
            self.summary = summary
            self.tags = tags
            self.teams = teams
            self.trafficExposure = trafficExposure
            self.variants = variants
            self.warehouseExposureConfiguration = warehouseExposureConfiguration
        }
    }
}
