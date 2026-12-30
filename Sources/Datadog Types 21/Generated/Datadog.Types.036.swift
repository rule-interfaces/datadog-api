public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIAuditLogsIntegrationAccountUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OpenAIAuditLogsIntegrationAccountUpdateAttributes
        public var id: String
        public let type: Datadog.OpenAIAuditLogsIntegrationAccountUpdateData.TypeValue

        public init(attributes: Datadog.OpenAIAuditLogsIntegrationAccountUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.OpenAIAuditLogsIntegrationAccountUpdateAttributes, id: String, type: Datadog.OpenAIAuditLogsIntegrationAccountUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OpenAIAuditLogsIntegrationAccountUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OpenAIAuditLogsIntegrationAccountUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
