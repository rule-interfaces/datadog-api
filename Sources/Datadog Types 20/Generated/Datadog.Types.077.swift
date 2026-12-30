public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatGPTEnterpriseIntegrationAccountUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ChatGPTEnterpriseIntegrationAccountUpdateAttributes
        public var id: String
        public let type: Datadog.ChatGPTEnterpriseIntegrationAccountUpdateData.TypeValue

        public init(attributes: Datadog.ChatGPTEnterpriseIntegrationAccountUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.ChatGPTEnterpriseIntegrationAccountUpdateAttributes, id: String, type: Datadog.ChatGPTEnterpriseIntegrationAccountUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ChatGPTEnterpriseIntegrationAccountUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ChatGPTEnterpriseIntegrationAccountUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
