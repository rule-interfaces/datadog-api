public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIComplianceIntegrationAccountCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OpenAIComplianceIntegrationAccountCreateAttributes
        public let type: Datadog.OpenAIComplianceIntegrationAccountCreateData.TypeValue

        public init(attributes: Datadog.OpenAIComplianceIntegrationAccountCreateAttributes) {
            self.attributes = attributes
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.OpenAIComplianceIntegrationAccountCreateAttributes, type: Datadog.OpenAIComplianceIntegrationAccountCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.OpenAIComplianceIntegrationAccountCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OpenAIComplianceIntegrationAccountCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
