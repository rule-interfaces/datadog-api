public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindingLinearIssueResult: Hashable, Sendable, JSON.Coded {
        public var accountId: String?
        public var issueId: String?
        public var issueKey: String?
        public var teamId: String?
        public var url: String?

        public init(accountId: String? = nil, issueId: String? = nil, issueKey: String? = nil, teamId: String? = nil, url: String? = nil) {
            self.accountId = accountId
            self.issueId = issueId
            self.issueKey = issueKey
            self.teamId = teamId
            self.url = url
        }
    }
}
