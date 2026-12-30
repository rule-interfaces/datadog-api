public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraIssueLinkAttributes: Hashable, Sendable, JSON.Coded {
        public var jiraIssueUrl: String

        public init(jiraIssueUrl: String) {
            self.jiraIssueUrl = jiraIssueUrl
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListEntityCatalogResponseLinks: Hashable, Sendable, JSON.Coded {
        public var next: String?
        public var previous: String?
        public var `self`: String?

        public init(next: String? = nil, previous: String? = nil, self _self: String? = nil) {
            self.next = next
            self.previous = previous
            self.`self` = _self
        }
    }
}
