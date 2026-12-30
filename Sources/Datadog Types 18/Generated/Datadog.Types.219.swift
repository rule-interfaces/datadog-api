public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIAPIKeyUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.OpenAIAPIKeyUpdate.TypeValue
        public var apiToken: Datadog.OpenAIAPIKeyUpdateApiToken?

        public init(apiToken: Datadog.OpenAIAPIKeyUpdateApiToken? = nil) {
            self.apiToken = apiToken
            self.type = .openAiapiKey
        }

        private init(type: Datadog.OpenAIAPIKeyUpdate.TypeValue, apiToken: Datadog.OpenAIAPIKeyUpdateApiToken?) {
            self.type = type
            self.apiToken = apiToken
        }
    }
}

extension Datadog.OpenAIAPIKeyUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OpenAIAPIKeyUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openAiapiKey = "OpenAIAPIKey"
    }
}
