public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsMetricV2DTODataAttributesPercentileAggregationDatadogMetricMeasure: Hashable, Sendable, JSON.Coded {
        public var columnName: String?
        public var columnType: String?
        public var filters: JSON?
        public var name: String?
        public var query: String?
        public var sourceDefinitionFilter: JSON?
        public var sourceSubtype: String?
        public var sourceType: String?

        public init(
            columnName: String? = nil,
            columnType: String? = nil,
            filters: JSON? = nil,
            name: String? = nil,
            query: String? = nil,
            sourceDefinitionFilter: JSON? = nil,
            sourceSubtype: String? = nil,
            sourceType: String? = nil
        ) {
            self.columnName = columnName
            self.columnType = columnType
            self.filters = filters
            self.name = name
            self.query = query
            self.sourceDefinitionFilter = sourceDefinitionFilter
            self.sourceSubtype = sourceSubtype
            self.sourceType = sourceType
        }
    }
}
