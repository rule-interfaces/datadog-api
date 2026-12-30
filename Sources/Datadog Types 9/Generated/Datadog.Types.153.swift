public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CIAppGitHubAccountAttributes: Hashable, Sendable, JSON.Coded {
        public var account: String?
        public var enabled: Bool?
        public var host: String?
        public var repoCount: Int64?
        public var repositories: [Datadog.CIAppGitHubAccountRepository]?

        public init(account: String? = nil, enabled: Bool? = nil, host: String? = nil, repoCount: Int64? = nil, repositories: [Datadog.CIAppGitHubAccountRepository]? = nil) {
            self.account = account
            self.enabled = enabled
            self.host = host
            self.repoCount = repoCount
            self.repositories = repositories
        }
    }
}
