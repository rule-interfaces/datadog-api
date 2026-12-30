public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitlabIntegrationUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.GitlabIntegrationUpdate.TypeValue
        public var credentials: Datadog.GitlabAPIKeyUpdate?

        public init(credentials: Datadog.GitlabAPIKeyUpdate? = nil) {
            self.credentials = credentials
            self.type = .gitlab
        }

        private init(type: Datadog.GitlabIntegrationUpdate.TypeValue, credentials: Datadog.GitlabAPIKeyUpdate?) {
            self.type = type
            self.credentials = credentials
        }
    }
}

extension Datadog.GitlabIntegrationUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GitlabIntegrationUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitlab = "Gitlab"
    }
}
