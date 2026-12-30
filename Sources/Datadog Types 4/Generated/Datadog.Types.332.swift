public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueCaseLinearIssueResult: Hashable, Sendable, JSON.Coded {
        public var accountId: String?
        public var issueId: String?
        public var issueKey: String?
        public var issueUrl: String?
        public var teamId: String?

        public init(accountId: String? = nil, issueId: String? = nil, issueKey: String? = nil, issueUrl: String? = nil, teamId: String? = nil) {
            self.accountId = accountId
            self.issueId = issueId
            self.issueKey = issueKey
            self.issueUrl = issueUrl
            self.teamId = teamId
        }
    }
}
