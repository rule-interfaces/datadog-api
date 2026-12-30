public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIModelInferenceIntegrationAccountUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OpenAIModelInferenceIntegrationAccountUpdateAttributes
        public var id: String
        public let type: Datadog.OpenAIModelInferenceIntegrationAccountUpdateData.TypeValue

        public init(attributes: Datadog.OpenAIModelInferenceIntegrationAccountUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.OpenAIModelInferenceIntegrationAccountUpdateAttributes, id: String, type: Datadog.OpenAIModelInferenceIntegrationAccountUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OpenAIModelInferenceIntegrationAccountUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OpenAIModelInferenceIntegrationAccountUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
