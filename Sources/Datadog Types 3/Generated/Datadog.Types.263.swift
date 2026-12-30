public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsNullableDatadogPercentileMeasureInput: Hashable, Sendable, JSON.Coded {
        public var columnName: String
        public var columnType: String
        public var name: String
        public var sourceSubtype: String
        public var sourceType: String
        public var filters: JSON?
        public var query: String?
        public var sourceDefinitionFilter: JSON?

        public init(columnName: String, columnType: String, name: String, sourceSubtype: String, sourceType: String, filters: JSON? = nil, query: String? = nil, sourceDefinitionFilter: JSON? = nil) {
            self.columnName = columnName
            self.columnType = columnType
            self.name = name
            self.sourceSubtype = sourceSubtype
            self.sourceType = sourceType
            self.filters = filters
            self.query = query
            self.sourceDefinitionFilter = sourceDefinitionFilter
        }
    }
}
