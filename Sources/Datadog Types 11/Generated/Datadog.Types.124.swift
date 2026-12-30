public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitHubCloudAuthPersonaMappingCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var accountIdentifier: String
        public var claimMatchers: Datadog.GitHubOIDCClaimPatterns

        public init(accountIdentifier: String, claimMatchers: Datadog.GitHubOIDCClaimPatterns) {
            self.accountIdentifier = accountIdentifier
            self.claimMatchers = claimMatchers
        }
    }
}
