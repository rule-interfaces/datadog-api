public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaudeComplianceIntegrationAccountResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ClaudeComplianceIntegrationAccountResponseAttributes
        public var id: String
        public let type: Datadog.ClaudeComplianceIntegrationAccountResponseData.TypeValue

        public init(attributes: Datadog.ClaudeComplianceIntegrationAccountResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.ClaudeComplianceIntegrationAccountResponseAttributes, id: String, type: Datadog.ClaudeComplianceIntegrationAccountResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ClaudeComplianceIntegrationAccountResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ClaudeComplianceIntegrationAccountResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
