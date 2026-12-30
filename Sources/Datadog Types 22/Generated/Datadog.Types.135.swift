public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicUsageAndCostsIntegrationAccountResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AnthropicUsageAndCostsIntegrationAccountResponseAttributes
        public var id: String
        public let type: Datadog.AnthropicUsageAndCostsIntegrationAccountResponseData.TypeValue

        public init(attributes: Datadog.AnthropicUsageAndCostsIntegrationAccountResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.AnthropicUsageAndCostsIntegrationAccountResponseAttributes, id: String, type: Datadog.AnthropicUsageAndCostsIntegrationAccountResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AnthropicUsageAndCostsIntegrationAccountResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AnthropicUsageAndCostsIntegrationAccountResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
