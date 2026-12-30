public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubIntegration: Hashable, Sendable, JSON.Coded {
        public var credentials: Datadog.GithubCredentials
        public let type: Datadog.GithubIntegration.TypeValue

        public init(credentials: Datadog.GithubCredentials) {
            self.credentials = credentials
            self.type = .github
        }

        private init(credentials: Datadog.GithubCredentials, type: Datadog.GithubIntegration.TypeValue) {
            self.credentials = credentials
            self.type = type
        }
    }
}

extension Datadog.GithubIntegration.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GithubIntegration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case github = "Github"
    }
}
