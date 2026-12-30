public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubPersonalAccessTokenUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.GithubPersonalAccessTokenUpdate.TypeValue
        public var accessToken: Datadog.GithubPersonalAccessTokenUpdateAccessToken?
        public var hostname: Datadog.GithubPersonalAccessTokenUpdateHostname?

        public init(accessToken: Datadog.GithubPersonalAccessTokenUpdateAccessToken? = nil, hostname: Datadog.GithubPersonalAccessTokenUpdateHostname? = nil) {
            self.accessToken = accessToken
            self.hostname = hostname
            self.type = .githubPersonalAccessToken
        }

        private init(
            type: Datadog.GithubPersonalAccessTokenUpdate.TypeValue,
            accessToken: Datadog.GithubPersonalAccessTokenUpdateAccessToken?,
            hostname: Datadog.GithubPersonalAccessTokenUpdateHostname?
        ) {
            self.type = type
            self.accessToken = accessToken
            self.hostname = hostname
        }
    }
}

extension Datadog.GithubPersonalAccessTokenUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GithubPersonalAccessTokenUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubPersonalAccessToken = "GithubPersonalAccessToken"
    }
}
