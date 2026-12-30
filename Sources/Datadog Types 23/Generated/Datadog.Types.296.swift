public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubIntegrationUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.GithubIntegrationUpdate.TypeValue
        public var credentials: Datadog.GithubCredentialsUpdate?

        public init(credentials: Datadog.GithubCredentialsUpdate? = nil) {
            self.credentials = credentials
            self.type = .github
        }

        private init(type: Datadog.GithubIntegrationUpdate.TypeValue, credentials: Datadog.GithubCredentialsUpdate?) {
            self.type = type
            self.credentials = credentials
        }
    }
}

extension Datadog.GithubIntegrationUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GithubIntegrationUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case github = "Github"
    }
}
