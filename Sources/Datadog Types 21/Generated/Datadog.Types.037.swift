public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAICodexIntegrationAccountCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OpenAICodexIntegrationAccountCreateAttributes
        public let type: Datadog.OpenAICodexIntegrationAccountCreateData.TypeValue

        public init(attributes: Datadog.OpenAICodexIntegrationAccountCreateAttributes) {
            self.attributes = attributes
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.OpenAICodexIntegrationAccountCreateAttributes, type: Datadog.OpenAICodexIntegrationAccountCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.OpenAICodexIntegrationAccountCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OpenAICodexIntegrationAccountCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
