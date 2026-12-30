public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIAuditLogsIntegrationAccountCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OpenAIAuditLogsIntegrationAccountCreateAttributes
        public let type: Datadog.OpenAIAuditLogsIntegrationAccountCreateData.TypeValue

        public init(attributes: Datadog.OpenAIAuditLogsIntegrationAccountCreateAttributes) {
            self.attributes = attributes
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.OpenAIAuditLogsIntegrationAccountCreateAttributes, type: Datadog.OpenAIAuditLogsIntegrationAccountCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.OpenAIAuditLogsIntegrationAccountCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OpenAIAuditLogsIntegrationAccountCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
