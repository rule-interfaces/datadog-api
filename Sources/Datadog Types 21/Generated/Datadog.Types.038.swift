public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAICodexIntegrationAccountUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OpenAICodexIntegrationAccountUpdateAttributes
        public var id: String
        public let type: Datadog.OpenAICodexIntegrationAccountUpdateData.TypeValue

        public init(attributes: Datadog.OpenAICodexIntegrationAccountUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.OpenAICodexIntegrationAccountUpdateAttributes, id: String, type: Datadog.OpenAICodexIntegrationAccountUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OpenAICodexIntegrationAccountUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OpenAICodexIntegrationAccountUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
