public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuesSearchResultRelationships: Hashable, Sendable, JSON.Coded {
        public var issue: Datadog.IssuesSearchResultIssueRelationship?

        public init(issue: Datadog.IssuesSearchResultIssueRelationship? = nil) {
            self.issue = issue
        }
    }
}
