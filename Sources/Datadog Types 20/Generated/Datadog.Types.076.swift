public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatGPTEnterpriseIntegrationAccountCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ChatGPTEnterpriseIntegrationAccountCreateAttributes
        public let type: Datadog.ChatGPTEnterpriseIntegrationAccountCreateData.TypeValue

        public init(attributes: Datadog.ChatGPTEnterpriseIntegrationAccountCreateAttributes) {
            self.attributes = attributes
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.ChatGPTEnterpriseIntegrationAccountCreateAttributes, type: Datadog.ChatGPTEnterpriseIntegrationAccountCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ChatGPTEnterpriseIntegrationAccountCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ChatGPTEnterpriseIntegrationAccountCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
