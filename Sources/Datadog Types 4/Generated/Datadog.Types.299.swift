public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraIntegrationMetadataIssuesItem: Hashable, Sendable, JSON.Coded {
        public var account: String
        public var projectKey: String
        public var issueKey: String?
        public var issuetypeId: String?
        public var redirectUrl: String?

        public init(account: String, projectKey: String, issueKey: String? = nil, issuetypeId: String? = nil, redirectUrl: String? = nil) {
            self.account = account
            self.projectKey = projectKey
            self.issueKey = issueKey
            self.issuetypeId = issuetypeId
            self.redirectUrl = redirectUrl
        }
    }
}
