public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubAppUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.GithubAppUpdate.TypeValue
        public var githubAppId: Datadog.GithubAppUpdateGithubAppId?
        public var githubInstallationId: Datadog.GithubAppUpdateGithubInstallationId?
        public var hostname: Datadog.GithubAppUpdateHostname?
        public var privateKey: Datadog.GithubAppUpdatePrivateKey?

        public init(
            githubAppId: Datadog.GithubAppUpdateGithubAppId? = nil,
            githubInstallationId: Datadog.GithubAppUpdateGithubInstallationId? = nil,
            hostname: Datadog.GithubAppUpdateHostname? = nil,
            privateKey: Datadog.GithubAppUpdatePrivateKey? = nil
        ) {
            self.githubAppId = githubAppId
            self.githubInstallationId = githubInstallationId
            self.hostname = hostname
            self.privateKey = privateKey
            self.type = .githubApp
        }

        private init(
            type: Datadog.GithubAppUpdate.TypeValue,
            githubAppId: Datadog.GithubAppUpdateGithubAppId?,
            githubInstallationId: Datadog.GithubAppUpdateGithubInstallationId?,
            hostname: Datadog.GithubAppUpdateHostname?,
            privateKey: Datadog.GithubAppUpdatePrivateKey?
        ) {
            self.type = type
            self.githubAppId = githubAppId
            self.githubInstallationId = githubInstallationId
            self.hostname = hostname
            self.privateKey = privateKey
        }
    }
}

extension Datadog.GithubAppUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GithubAppUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubApp = "GithubApp"
    }
}
