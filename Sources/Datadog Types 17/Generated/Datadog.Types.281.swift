public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeminiAPIKey: Hashable, Sendable, JSON.Coded {
        public var apiKey: Datadog.GeminiAPIKeyApiKey
        public let type: Datadog.GeminiAPIKey.TypeValue

        public init(apiKey: Datadog.GeminiAPIKeyApiKey) {
            self.apiKey = apiKey
            self.type = .geminiApiKey
        }

        private init(apiKey: Datadog.GeminiAPIKeyApiKey, type: Datadog.GeminiAPIKey.TypeValue) {
            self.apiKey = apiKey
            self.type = type
        }
    }
}

extension Datadog.GeminiAPIKey.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GeminiAPIKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case geminiApiKey = "GeminiAPIKey"
    }
}
