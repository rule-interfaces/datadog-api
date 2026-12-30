public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CIAppGitHubAccountUpdateRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var account: String
        public var enabled: Bool?
        public var host: String?
        public var repository: Datadog.CIAppGitHubAccountUpdateRequestRepository?

        public init(account: String, enabled: Bool? = nil, host: String? = nil, repository: Datadog.CIAppGitHubAccountUpdateRequestRepository? = nil) {
            self.account = account
            self.enabled = enabled
            self.host = host
            self.repository = repository
        }
    }
}
