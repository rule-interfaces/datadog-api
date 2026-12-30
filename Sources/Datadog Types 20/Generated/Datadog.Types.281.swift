public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicIntegration: Hashable, Sendable, JSON.Coded {
        public var credentials: Datadog.AnthropicAPIKey
        public let type: Datadog.AnthropicIntegration.TypeValue

        public init(credentials: Datadog.AnthropicAPIKey) {
            self.credentials = credentials
            self.type = .anthropic
        }

        private init(credentials: Datadog.AnthropicAPIKey, type: Datadog.AnthropicIntegration.TypeValue) {
            self.credentials = credentials
            self.type = type
        }
    }
}

extension Datadog.AnthropicIntegration.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AnthropicIntegration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case anthropic = "Anthropic"
    }
}
