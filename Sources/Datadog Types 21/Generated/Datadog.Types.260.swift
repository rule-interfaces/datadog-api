public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIIntegrationUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.OpenAIIntegrationUpdate.TypeValue
        public var credentials: Datadog.OpenAIAPIKeyUpdate?

        public init(credentials: Datadog.OpenAIAPIKeyUpdate? = nil) {
            self.credentials = credentials
            self.type = .openAi
        }

        private init(type: Datadog.OpenAIIntegrationUpdate.TypeValue, credentials: Datadog.OpenAIAPIKeyUpdate?) {
            self.type = type
            self.credentials = credentials
        }
    }
}

extension Datadog.OpenAIIntegrationUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OpenAIIntegrationUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openAi = "OpenAI"
    }
}
