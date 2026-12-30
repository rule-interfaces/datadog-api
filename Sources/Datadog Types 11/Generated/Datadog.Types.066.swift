public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsUpdateMetricSQLModelV2RequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var sql: String
        public var subjectTypes: [Datadog.ExperimentsCreateExposureSQLModelV2RequestDataAttributesSubjectTypesItems]
        public var timestampColumn: String
        public var datePartitionColumn: String?
        public var description: String?
        public var measures: [Datadog.ExperimentsCreateMetricSQLModelV2RequestDataAttributesMeasuresItems]?
        public var migrationMetadata: JSON?
        public var properties: [Datadog.ExperimentsMetricSQLModelPropertyInput]?

        public init(
            name: String,
            sql: String,
            subjectTypes: [Datadog.ExperimentsCreateExposureSQLModelV2RequestDataAttributesSubjectTypesItems],
            timestampColumn: String,
            datePartitionColumn: String? = nil,
            description: String? = nil,
            measures: [Datadog.ExperimentsCreateMetricSQLModelV2RequestDataAttributesMeasuresItems]? = nil,
            migrationMetadata: JSON? = nil,
            properties: [Datadog.ExperimentsMetricSQLModelPropertyInput]? = nil
        ) {
            self.name = name
            self.sql = sql
            self.subjectTypes = subjectTypes
            self.timestampColumn = timestampColumn
            self.datePartitionColumn = datePartitionColumn
            self.description = description
            self.measures = measures
            self.migrationMetadata = migrationMetadata
            self.properties = properties
        }
    }
}
