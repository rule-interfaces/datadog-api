public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicAPIKey: Hashable, Sendable, JSON.Coded {
        public var apiToken: Datadog.AnthropicAPIKeyApiToken
        public let type: Datadog.AnthropicAPIKey.TypeValue

        public init(apiToken: Datadog.AnthropicAPIKeyApiToken) {
            self.apiToken = apiToken
            self.type = .anthropicApiKey
        }

        private init(apiToken: Datadog.AnthropicAPIKeyApiToken, type: Datadog.AnthropicAPIKey.TypeValue) {
            self.apiToken = apiToken
            self.type = type
        }
    }
}

extension Datadog.AnthropicAPIKey.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AnthropicAPIKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case anthropicApiKey = "AnthropicAPIKey"
    }
}
