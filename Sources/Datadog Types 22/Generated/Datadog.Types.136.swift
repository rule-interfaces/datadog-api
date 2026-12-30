public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatGPTEnterpriseIntegrationAccountResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ChatGPTEnterpriseIntegrationAccountResponseAttributes
        public var id: String
        public let type: Datadog.ChatGPTEnterpriseIntegrationAccountResponseData.TypeValue

        public init(attributes: Datadog.ChatGPTEnterpriseIntegrationAccountResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.ChatGPTEnterpriseIntegrationAccountResponseAttributes, id: String, type: Datadog.ChatGPTEnterpriseIntegrationAccountResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ChatGPTEnterpriseIntegrationAccountResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ChatGPTEnterpriseIntegrationAccountResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
