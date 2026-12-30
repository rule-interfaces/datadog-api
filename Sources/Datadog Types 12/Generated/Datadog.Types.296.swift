public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentSearchResponseNumericFacetData: Hashable, Sendable, JSON.Coded {
        public var aggregates: Datadog.IncidentSearchResponseNumericFacetDataAggregates
        public var name: String

        public init(aggregates: Datadog.IncidentSearchResponseNumericFacetDataAggregates, name: String) {
            self.aggregates = aggregates
            self.name = name
        }
    }
}
