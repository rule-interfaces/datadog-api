public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureOpenAIIntegrationAccountCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AzureOpenAIIntegrationAccountCreateAttributes
        public let type: Datadog.AzureOpenAIIntegrationAccountCreateData.TypeValue

        public init(attributes: Datadog.AzureOpenAIIntegrationAccountCreateAttributes) {
            self.attributes = attributes
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.AzureOpenAIIntegrationAccountCreateAttributes, type: Datadog.AzureOpenAIIntegrationAccountCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.AzureOpenAIIntegrationAccountCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AzureOpenAIIntegrationAccountCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
