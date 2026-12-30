public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsUpdateExposureSQLModelV2RequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var experimentColumn: String
        public var name: String
        public var sql: String
        public var subjectTypes: [Datadog.ExperimentsCreateExposureSQLModelV2RequestDataAttributesSubjectTypesItems]
        public var timestampColumn: String
        public var variantColumn: String
        public var datePartitionColumn: String?
        public var migrationMetadata: JSON?
        public var properties: [Datadog.ExperimentsSQLModelPropertyInput]?

        public init(
            experimentColumn: String,
            name: String,
            sql: String,
            subjectTypes: [Datadog.ExperimentsCreateExposureSQLModelV2RequestDataAttributesSubjectTypesItems],
            timestampColumn: String,
            variantColumn: String,
            datePartitionColumn: String? = nil,
            migrationMetadata: JSON? = nil,
            properties: [Datadog.ExperimentsSQLModelPropertyInput]? = nil
        ) {
            self.experimentColumn = experimentColumn
            self.name = name
            self.sql = sql
            self.subjectTypes = subjectTypes
            self.timestampColumn = timestampColumn
            self.variantColumn = variantColumn
            self.datePartitionColumn = datePartitionColumn
            self.migrationMetadata = migrationMetadata
            self.properties = properties
        }
    }
}
