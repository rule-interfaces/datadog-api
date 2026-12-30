public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubPersonalAccessToken: Hashable, Sendable, JSON.Coded {
        public var accessToken: Datadog.GithubPersonalAccessTokenAccessToken
        public let type: Datadog.GithubPersonalAccessToken.TypeValue
        public var hostname: Datadog.GithubPersonalAccessTokenHostname?

        public init(accessToken: Datadog.GithubPersonalAccessTokenAccessToken, hostname: Datadog.GithubPersonalAccessTokenHostname? = nil) {
            self.accessToken = accessToken
            self.hostname = hostname
            self.type = .githubPersonalAccessToken
        }

        private init(accessToken: Datadog.GithubPersonalAccessTokenAccessToken, type: Datadog.GithubPersonalAccessToken.TypeValue, hostname: Datadog.GithubPersonalAccessTokenHostname?) {
            self.accessToken = accessToken
            self.type = type
            self.hostname = hostname
        }
    }
}

extension Datadog.GithubPersonalAccessToken.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GithubPersonalAccessToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubPersonalAccessToken = "GithubPersonalAccessToken"
    }
}
