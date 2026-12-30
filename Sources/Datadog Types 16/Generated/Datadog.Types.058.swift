public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaudeComplianceIntegrationAccountCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ClaudeComplianceIntegrationAccountCreateAttributes
        public let type: Datadog.ClaudeComplianceIntegrationAccountCreateData.TypeValue

        public init(attributes: Datadog.ClaudeComplianceIntegrationAccountCreateAttributes) {
            self.attributes = attributes
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.ClaudeComplianceIntegrationAccountCreateAttributes, type: Datadog.ClaudeComplianceIntegrationAccountCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ClaudeComplianceIntegrationAccountCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ClaudeComplianceIntegrationAccountCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
