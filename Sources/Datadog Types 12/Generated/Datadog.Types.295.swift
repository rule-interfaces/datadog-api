public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentSearchResponsePropertyFieldFacetData: Hashable, Sendable, JSON.Coded {
        public var facets: [Datadog.IncidentSearchResponseFieldFacetData]
        public var name: String
        public var aggregates: Datadog.IncidentSearchResponseNumericFacetDataAggregates?

        public init(facets: [Datadog.IncidentSearchResponseFieldFacetData], name: String, aggregates: Datadog.IncidentSearchResponseNumericFacetDataAggregates? = nil) {
            self.facets = facets
            self.name = name
            self.aggregates = aggregates
        }
    }
}
