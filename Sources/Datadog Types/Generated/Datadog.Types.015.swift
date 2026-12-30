public import Datadog_Types_1
public import Datadog_Types_21
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuesSearchResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.IssuesSearchResult]?
        public var included: [Datadog.IssuesSearchResultIncluded]?

        public init(data: [Datadog.IssuesSearchResult]? = nil, included: [Datadog.IssuesSearchResultIncluded]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
