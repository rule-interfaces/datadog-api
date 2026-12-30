public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureOpenAIIntegrationAccountResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AzureOpenAIIntegrationAccountResponseAttributes
        public var id: String
        public let type: Datadog.AzureOpenAIIntegrationAccountResponseData.TypeValue

        public init(attributes: Datadog.AzureOpenAIIntegrationAccountResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.AzureOpenAIIntegrationAccountResponseAttributes, id: String, type: Datadog.AzureOpenAIIntegrationAccountResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AzureOpenAIIntegrationAccountResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AzureOpenAIIntegrationAccountResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
