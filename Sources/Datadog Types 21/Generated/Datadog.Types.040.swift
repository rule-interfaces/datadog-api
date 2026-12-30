public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIComplianceIntegrationAccountUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OpenAIComplianceIntegrationAccountUpdateAttributes
        public var id: String
        public let type: Datadog.OpenAIComplianceIntegrationAccountUpdateData.TypeValue

        public init(attributes: Datadog.OpenAIComplianceIntegrationAccountUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.OpenAIComplianceIntegrationAccountUpdateAttributes, id: String, type: Datadog.OpenAIComplianceIntegrationAccountUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OpenAIComplianceIntegrationAccountUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OpenAIComplianceIntegrationAccountUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
