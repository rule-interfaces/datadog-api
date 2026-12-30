public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeminiIntegrationUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.GeminiIntegrationUpdate.TypeValue
        public var credentials: Datadog.GeminiAPIKeyUpdate?

        public init(credentials: Datadog.GeminiAPIKeyUpdate? = nil) {
            self.credentials = credentials
            self.type = .gemini
        }

        private init(type: Datadog.GeminiIntegrationUpdate.TypeValue, credentials: Datadog.GeminiAPIKeyUpdate?) {
            self.type = type
            self.credentials = credentials
        }
    }
}

extension Datadog.GeminiIntegrationUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GeminiIntegrationUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gemini = "Gemini"
    }
}
