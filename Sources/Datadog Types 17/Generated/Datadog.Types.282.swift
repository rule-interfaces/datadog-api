public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitlabAPIKey: Hashable, Sendable, JSON.Coded {
        public var apiToken: Datadog.GitlabAPIKeyApiToken
        public let type: Datadog.GitlabAPIKey.TypeValue

        public init(apiToken: Datadog.GitlabAPIKeyApiToken) {
            self.apiToken = apiToken
            self.type = .gitlabApiKey
        }

        private init(apiToken: Datadog.GitlabAPIKeyApiToken, type: Datadog.GitlabAPIKey.TypeValue) {
            self.apiToken = apiToken
            self.type = type
        }
    }
}

extension Datadog.GitlabAPIKey.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GitlabAPIKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitlabApiKey = "GitlabAPIKey"
    }
}
