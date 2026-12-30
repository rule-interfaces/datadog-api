public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIIntegration: Hashable, Sendable, JSON.Coded {
        public var credentials: Datadog.OpenAIAPIKey
        public let type: Datadog.OpenAIIntegration.TypeValue

        public init(credentials: Datadog.OpenAIAPIKey) {
            self.credentials = credentials
            self.type = .openAi
        }

        private init(credentials: Datadog.OpenAIAPIKey, type: Datadog.OpenAIIntegration.TypeValue) {
            self.credentials = credentials
            self.type = type
        }
    }
}

extension Datadog.OpenAIIntegration.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OpenAIIntegration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openAi = "OpenAI"
    }
}
