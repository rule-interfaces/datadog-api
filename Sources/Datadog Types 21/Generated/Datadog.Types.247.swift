public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeminiIntegration: Hashable, Sendable, JSON.Coded {
        public var credentials: Datadog.GeminiAPIKey
        public let type: Datadog.GeminiIntegration.TypeValue

        public init(credentials: Datadog.GeminiAPIKey) {
            self.credentials = credentials
            self.type = .gemini
        }

        private init(credentials: Datadog.GeminiAPIKey, type: Datadog.GeminiIntegration.TypeValue) {
            self.credentials = credentials
            self.type = type
        }
    }
}

extension Datadog.GeminiIntegration.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GeminiIntegration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gemini = "Gemini"
    }
}
