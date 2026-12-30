public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubApp: Hashable, Sendable, JSON.Coded {
        public var githubAppId: Datadog.GithubAppGithubAppId
        public var githubInstallationId: Datadog.GithubAppGithubInstallationId
        public var privateKey: Datadog.GithubAppPrivateKey
        public let type: Datadog.GithubApp.TypeValue
        public var hostname: Datadog.GithubAppHostname?

        public init(
            githubAppId: Datadog.GithubAppGithubAppId,
            githubInstallationId: Datadog.GithubAppGithubInstallationId,
            privateKey: Datadog.GithubAppPrivateKey,
            hostname: Datadog.GithubAppHostname? = nil
        ) {
            self.githubAppId = githubAppId
            self.githubInstallationId = githubInstallationId
            self.privateKey = privateKey
            self.hostname = hostname
            self.type = .githubApp
        }

        private init(
            githubAppId: Datadog.GithubAppGithubAppId,
            githubInstallationId: Datadog.GithubAppGithubInstallationId,
            privateKey: Datadog.GithubAppPrivateKey,
            type: Datadog.GithubApp.TypeValue,
            hostname: Datadog.GithubAppHostname?
        ) {
            self.githubAppId = githubAppId
            self.githubInstallationId = githubInstallationId
            self.privateKey = privateKey
            self.type = type
            self.hostname = hostname
        }
    }
}

extension Datadog.GithubApp.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GithubApp {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubApp = "GithubApp"
    }
}
