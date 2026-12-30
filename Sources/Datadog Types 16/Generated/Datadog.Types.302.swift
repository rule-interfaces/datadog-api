public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicAPIKeyUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.AnthropicAPIKeyUpdate.TypeValue
        public var apiToken: Datadog.AnthropicAPIKeyUpdateApiToken?

        public init(apiToken: Datadog.AnthropicAPIKeyUpdateApiToken? = nil) {
            self.apiToken = apiToken
            self.type = .anthropicApiKey
        }

        private init(type: Datadog.AnthropicAPIKeyUpdate.TypeValue, apiToken: Datadog.AnthropicAPIKeyUpdateApiToken?) {
            self.type = type
            self.apiToken = apiToken
        }
    }
}

extension Datadog.AnthropicAPIKeyUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AnthropicAPIKeyUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case anthropicApiKey = "AnthropicAPIKey"
    }
}
