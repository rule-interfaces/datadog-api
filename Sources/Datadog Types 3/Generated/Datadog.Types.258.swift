public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsNullableDatadogMetricMeasureInput: Hashable, Sendable, JSON.Coded {
        public var columnType: String
        public var name: String
        public var sourceSubtype: String
        public var sourceType: String
        public var columnName: String?
        public var filters: JSON?
        public var query: String?
        public var sourceDefinitionFilter: JSON?

        public init(
            columnType: String,
            name: String,
            sourceSubtype: String,
            sourceType: String,
            columnName: String? = nil,
            filters: JSON? = nil,
            query: String? = nil,
            sourceDefinitionFilter: JSON? = nil
        ) {
            self.columnType = columnType
            self.name = name
            self.sourceSubtype = sourceSubtype
            self.sourceType = sourceType
            self.columnName = columnName
            self.filters = filters
            self.query = query
            self.sourceDefinitionFilter = sourceDefinitionFilter
        }
    }
}
