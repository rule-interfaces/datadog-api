public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIAuditLogsIntegrationAccountResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OpenAIAuditLogsIntegrationAccountResponseAttributes
        public var id: String
        public let type: Datadog.OpenAIAuditLogsIntegrationAccountResponseData.TypeValue

        public init(attributes: Datadog.OpenAIAuditLogsIntegrationAccountResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.OpenAIAuditLogsIntegrationAccountResponseAttributes, id: String, type: Datadog.OpenAIAuditLogsIntegrationAccountResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OpenAIAuditLogsIntegrationAccountResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OpenAIAuditLogsIntegrationAccountResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
