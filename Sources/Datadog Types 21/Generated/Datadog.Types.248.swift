public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitlabIntegration: Hashable, Sendable, JSON.Coded {
        public var credentials: Datadog.GitlabAPIKey
        public let type: Datadog.GitlabIntegration.TypeValue

        public init(credentials: Datadog.GitlabAPIKey) {
            self.credentials = credentials
            self.type = .gitlab
        }

        private init(credentials: Datadog.GitlabAPIKey, type: Datadog.GitlabIntegration.TypeValue) {
            self.credentials = credentials
            self.type = type
        }
    }
}

extension Datadog.GitlabIntegration.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GitlabIntegration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitlab = "Gitlab"
    }
}
