public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIUsageAndCostsIntegrationAccountResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OpenAIUsageAndCostsIntegrationAccountResponseAttributes
        public var id: String
        public let type: Datadog.OpenAIUsageAndCostsIntegrationAccountResponseData.TypeValue

        public init(attributes: Datadog.OpenAIUsageAndCostsIntegrationAccountResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.OpenAIUsageAndCostsIntegrationAccountResponseAttributes, id: String, type: Datadog.OpenAIUsageAndCostsIntegrationAccountResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OpenAIUsageAndCostsIntegrationAccountResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OpenAIUsageAndCostsIntegrationAccountResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
