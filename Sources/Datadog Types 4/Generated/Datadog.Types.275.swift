public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraIssueResult: Hashable, Sendable, JSON.Coded {
        public var issueId: String?
        public var issueKey: String?
        public var issueUrl: String?
        public var projectKey: String?

        public init(issueId: String? = nil, issueKey: String? = nil, issueUrl: String? = nil, projectKey: String? = nil) {
            self.issueId = issueId
            self.issueKey = issueKey
            self.issueUrl = issueUrl
            self.projectKey = projectKey
        }
    }
}
