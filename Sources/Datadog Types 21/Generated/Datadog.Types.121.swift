public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuesSearchResult: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IssuesSearchResultAttributes
        public var id: String
        public let type: Datadog.IssuesSearchResult.TypeValue
        public var relationships: Datadog.IssuesSearchResultRelationships?

        public init(attributes: Datadog.IssuesSearchResultAttributes, id: String, relationships: Datadog.IssuesSearchResultRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .errorTrackingSearchResult
        }

        private init(attributes: Datadog.IssuesSearchResultAttributes, id: String, type: Datadog.IssuesSearchResult.TypeValue, relationships: Datadog.IssuesSearchResultRelationships?) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.IssuesSearchResult.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IssuesSearchResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case errorTrackingSearchResult = "error_tracking_search_result"
    }
}
