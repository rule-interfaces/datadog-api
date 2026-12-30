public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureOpenAIIntegrationAccountUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AzureOpenAIIntegrationAccountUpdateAttributes
        public var id: String
        public let type: Datadog.AzureOpenAIIntegrationAccountUpdateData.TypeValue

        public init(attributes: Datadog.AzureOpenAIIntegrationAccountUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.AzureOpenAIIntegrationAccountUpdateAttributes, id: String, type: Datadog.AzureOpenAIIntegrationAccountUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AzureOpenAIIntegrationAccountUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AzureOpenAIIntegrationAccountUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
