public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicUsageAndCostsIntegrationAccountCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AnthropicUsageAndCostsIntegrationAccountCreateAttributes
        public let type: Datadog.AnthropicUsageAndCostsIntegrationAccountCreateData.TypeValue

        public init(attributes: Datadog.AnthropicUsageAndCostsIntegrationAccountCreateAttributes) {
            self.attributes = attributes
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.AnthropicUsageAndCostsIntegrationAccountCreateAttributes, type: Datadog.AnthropicUsageAndCostsIntegrationAccountCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.AnthropicUsageAndCostsIntegrationAccountCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AnthropicUsageAndCostsIntegrationAccountCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
