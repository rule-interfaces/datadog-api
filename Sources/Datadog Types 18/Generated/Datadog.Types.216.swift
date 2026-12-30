public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIAPIKey: Hashable, Sendable, JSON.Coded {
        public var apiToken: Datadog.OpenAIAPIKeyApiToken
        public let type: Datadog.OpenAIAPIKey.TypeValue

        public init(apiToken: Datadog.OpenAIAPIKeyApiToken) {
            self.apiToken = apiToken
            self.type = .openAiapiKey
        }

        private init(apiToken: Datadog.OpenAIAPIKeyApiToken, type: Datadog.OpenAIAPIKey.TypeValue) {
            self.apiToken = apiToken
            self.type = type
        }
    }
}

extension Datadog.OpenAIAPIKey.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OpenAIAPIKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openAiapiKey = "OpenAIAPIKey"
    }
}
