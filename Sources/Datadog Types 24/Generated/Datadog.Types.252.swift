public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchSLOResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var facets: Datadog.SearchSLOResponseDataAttributesFacets?
        public var slos: [Datadog.SearchServiceLevelObjective]?

        public init(facets: Datadog.SearchSLOResponseDataAttributesFacets? = nil, slos: [Datadog.SearchServiceLevelObjective]? = nil) {
            self.facets = facets
            self.slos = slos
        }
    }
}
