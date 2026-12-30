public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIComplianceIntegrationAccountResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OpenAIComplianceIntegrationAccountResponseAttributes
        public var id: String
        public let type: Datadog.OpenAIComplianceIntegrationAccountResponseData.TypeValue

        @inline(never)
        public init(attributes: Datadog.OpenAIComplianceIntegrationAccountResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.OpenAIComplianceIntegrationAccountResponseAttributes, id: String, type: Datadog.OpenAIComplianceIntegrationAccountResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OpenAIComplianceIntegrationAccountResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OpenAIComplianceIntegrationAccountResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
