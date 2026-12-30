public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FacetInfoRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var facetId: String
        public var limit: Int64
        public var search: Datadog.FacetInfoRequestDataAttributesSearch?
        public var termSearch: Datadog.FacetInfoRequestDataAttributesTermSearch?

        public init(facetId: String, limit: Int64, search: Datadog.FacetInfoRequestDataAttributesSearch? = nil, termSearch: Datadog.FacetInfoRequestDataAttributesTermSearch? = nil) {
            self.facetId = facetId
            self.limit = limit
            self.search = search
            self.termSearch = termSearch
        }
    }
}
