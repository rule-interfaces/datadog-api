public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicUsageAndCostsIntegrationAccountUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AnthropicUsageAndCostsIntegrationAccountUpdateAttributes
        public var id: String
        public let type: Datadog.AnthropicUsageAndCostsIntegrationAccountUpdateData.TypeValue

        public init(attributes: Datadog.AnthropicUsageAndCostsIntegrationAccountUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.AnthropicUsageAndCostsIntegrationAccountUpdateAttributes, id: String, type: Datadog.AnthropicUsageAndCostsIntegrationAccountUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AnthropicUsageAndCostsIntegrationAccountUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AnthropicUsageAndCostsIntegrationAccountUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
