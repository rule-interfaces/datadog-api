public import Coder
public import Datadog_Types_1
public import Datadog_Types_3
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsMetricSQLModelV2DTODataAttributes: Hashable, Sendable, JSON.Coded {
        public var certifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var datePartitionColumn: String?
        public var description: String?
        public var eventCountMeasureId: String?
        public var experimentCount: Int64?
        public var isCertified: Bool?
        public var measures: [Datadog.ExperimentsMetricSQLModelV2DTODataAttributesMeasuresItems]?
        public var metricCount: Int64?
        public var migrationMetadata: JSON?
        public var name: String?
        public var properties: [Datadog.ExperimentsMetricSQLModelV2DTODataAttributesMeasuresItems]?
        public var sql: String?
        public var subjectTypes: [Datadog.ExperimentsMetricSQLModelV2DTODataAttributesSubjectTypesItems]?
        public var timestampColumn: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            certifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            datePartitionColumn: String? = nil,
            description: String? = nil,
            eventCountMeasureId: String? = nil,
            experimentCount: Int64? = nil,
            isCertified: Bool? = nil,
            measures: [Datadog.ExperimentsMetricSQLModelV2DTODataAttributesMeasuresItems]? = nil,
            metricCount: Int64? = nil,
            migrationMetadata: JSON? = nil,
            name: String? = nil,
            properties: [Datadog.ExperimentsMetricSQLModelV2DTODataAttributesMeasuresItems]? = nil,
            sql: String? = nil,
            subjectTypes: [Datadog.ExperimentsMetricSQLModelV2DTODataAttributesSubjectTypesItems]? = nil,
            timestampColumn: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.certifiedAt = certifiedAt
            self.createdAt = createdAt
            self.datePartitionColumn = datePartitionColumn
            self.description = description
            self.eventCountMeasureId = eventCountMeasureId
            self.experimentCount = experimentCount
            self.isCertified = isCertified
            self.measures = measures
            self.metricCount = metricCount
            self.migrationMetadata = migrationMetadata
            self.name = name
            self.properties = properties
            self.sql = sql
            self.subjectTypes = subjectTypes
            self.timestampColumn = timestampColumn
            self.updatedAt = updatedAt
        }
    }
}
