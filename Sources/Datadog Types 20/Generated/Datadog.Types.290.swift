public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicIntegrationUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.AnthropicIntegrationUpdate.TypeValue
        public var credentials: Datadog.AnthropicAPIKeyUpdate?

        public init(credentials: Datadog.AnthropicAPIKeyUpdate? = nil) {
            self.credentials = credentials
            self.type = .anthropic
        }

        private init(type: Datadog.AnthropicIntegrationUpdate.TypeValue, credentials: Datadog.AnthropicAPIKeyUpdate?) {
            self.type = type
            self.credentials = credentials
        }
    }
}

extension Datadog.AnthropicIntegrationUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AnthropicIntegrationUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case anthropic = "Anthropic"
    }
}
