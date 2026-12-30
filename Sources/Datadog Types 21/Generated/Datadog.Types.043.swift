public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIUsageAndCostsIntegrationAccountCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OpenAIUsageAndCostsIntegrationAccountCreateAttributes
        public let type: Datadog.OpenAIUsageAndCostsIntegrationAccountCreateData.TypeValue

        public init(attributes: Datadog.OpenAIUsageAndCostsIntegrationAccountCreateAttributes) {
            self.attributes = attributes
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.OpenAIUsageAndCostsIntegrationAccountCreateAttributes, type: Datadog.OpenAIUsageAndCostsIntegrationAccountCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.OpenAIUsageAndCostsIntegrationAccountCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OpenAIUsageAndCostsIntegrationAccountCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
