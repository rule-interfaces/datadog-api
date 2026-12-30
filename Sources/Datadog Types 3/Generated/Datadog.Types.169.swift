public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsExposureSQLModelV2DTODataAttributesItems: Hashable, Sendable, JSON.Coded {
        public var columnName: String?
        public var columnType: String?
        public var description: String?
        public var id: String?
        public var migrationMetadata: JSON?
        public var name: String?
        public var pipelineColumnSuffix: String?

        public init(
            columnName: String? = nil,
            columnType: String? = nil,
            description: String? = nil,
            id: String? = nil,
            migrationMetadata: JSON? = nil,
            name: String? = nil,
            pipelineColumnSuffix: String? = nil
        ) {
            self.columnName = columnName
            self.columnType = columnType
            self.description = description
            self.id = id
            self.migrationMetadata = migrationMetadata
            self.name = name
            self.pipelineColumnSuffix = pipelineColumnSuffix
        }
    }
}
