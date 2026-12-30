public import Coder
public import Datadog_Types_1
public import Datadog_Types_3
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsExposureSQLModelV2DTODataAttributes: Hashable, Sendable, JSON.Coded {
        public var archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var datePartitionColumn: String?
        public var experimentColumn: String?
        public var experimentCount: Int64?
        public var migrationMetadata: JSON?
        public var name: String?
        public var properties: [Datadog.ExperimentsExposureSQLModelV2DTODataAttributesItems]?
        public var sql: String?
        public var subjectTypes: [Datadog.ExperimentsCreateExposureSQLModelV2RequestDataAttributesSubjectTypesItems]?
        public var timestampColumn: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var variantColumn: String?

        public init(
            archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            datePartitionColumn: String? = nil,
            experimentColumn: String? = nil,
            experimentCount: Int64? = nil,
            migrationMetadata: JSON? = nil,
            name: String? = nil,
            properties: [Datadog.ExperimentsExposureSQLModelV2DTODataAttributesItems]? = nil,
            sql: String? = nil,
            subjectTypes: [Datadog.ExperimentsCreateExposureSQLModelV2RequestDataAttributesSubjectTypesItems]? = nil,
            timestampColumn: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            variantColumn: String? = nil
        ) {
            self.archivedAt = archivedAt
            self.createdAt = createdAt
            self.datePartitionColumn = datePartitionColumn
            self.experimentColumn = experimentColumn
            self.experimentCount = experimentCount
            self.migrationMetadata = migrationMetadata
            self.name = name
            self.properties = properties
            self.sql = sql
            self.subjectTypes = subjectTypes
            self.timestampColumn = timestampColumn
            self.updatedAt = updatedAt
            self.variantColumn = variantColumn
        }
    }
}
