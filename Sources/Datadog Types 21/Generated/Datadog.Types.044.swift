public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIUsageAndCostsIntegrationAccountUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OpenAIUsageAndCostsIntegrationAccountUpdateAttributes
        public var id: String
        public let type: Datadog.OpenAIUsageAndCostsIntegrationAccountUpdateData.TypeValue

        public init(attributes: Datadog.OpenAIUsageAndCostsIntegrationAccountUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.OpenAIUsageAndCostsIntegrationAccountUpdateAttributes, id: String, type: Datadog.OpenAIUsageAndCostsIntegrationAccountUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OpenAIUsageAndCostsIntegrationAccountUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OpenAIUsageAndCostsIntegrationAccountUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
