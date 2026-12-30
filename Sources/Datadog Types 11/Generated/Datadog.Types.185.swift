public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitHubCloudAuthIntakeMappingAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var claimMatchers: Datadog.GitHubOIDCClaimPatterns

        public init(claimMatchers: Datadog.GitHubOIDCClaimPatterns) {
            self.claimMatchers = claimMatchers
        }
    }
}
