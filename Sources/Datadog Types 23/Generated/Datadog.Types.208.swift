public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAICodexIntegrationAccountResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OpenAICodexIntegrationAccountResponseAttributes
        public var id: String
        public let type: Datadog.OpenAICodexIntegrationAccountResponseData.TypeValue

        public init(attributes: Datadog.OpenAICodexIntegrationAccountResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.OpenAICodexIntegrationAccountResponseAttributes, id: String, type: Datadog.OpenAICodexIntegrationAccountResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OpenAICodexIntegrationAccountResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OpenAICodexIntegrationAccountResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
