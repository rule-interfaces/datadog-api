public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitlabAPIKeyUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.GitlabAPIKeyUpdate.TypeValue
        public var apiToken: Datadog.GitlabAPIKeyUpdateApiToken?

        public init(apiToken: Datadog.GitlabAPIKeyUpdateApiToken? = nil) {
            self.apiToken = apiToken
            self.type = .gitlabApiKey
        }

        private init(type: Datadog.GitlabAPIKeyUpdate.TypeValue, apiToken: Datadog.GitlabAPIKeyUpdateApiToken?) {
            self.type = type
            self.apiToken = apiToken
        }
    }
}

extension Datadog.GitlabAPIKeyUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GitlabAPIKeyUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitlabApiKey = "GitlabAPIKey"
    }
}
