public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeminiAPIKeyUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.GeminiAPIKeyUpdate.TypeValue
        public var apiKey: Datadog.GeminiAPIKeyUpdateApiKey?

        public init(apiKey: Datadog.GeminiAPIKeyUpdateApiKey? = nil) {
            self.apiKey = apiKey
            self.type = .geminiApiKey
        }

        private init(type: Datadog.GeminiAPIKeyUpdate.TypeValue, apiKey: Datadog.GeminiAPIKeyUpdateApiKey?) {
            self.type = type
            self.apiKey = apiKey
        }
    }
}

extension Datadog.GeminiAPIKeyUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GeminiAPIKeyUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case geminiApiKey = "GeminiAPIKey"
    }
}
