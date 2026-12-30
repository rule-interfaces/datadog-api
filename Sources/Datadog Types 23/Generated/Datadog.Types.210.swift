public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIModelInferenceIntegrationAccountResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OpenAIModelInferenceIntegrationAccountResponseAttributes
        public var id: String
        public let type: Datadog.OpenAIModelInferenceIntegrationAccountResponseData.TypeValue

        public init(attributes: Datadog.OpenAIModelInferenceIntegrationAccountResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.OpenAIModelInferenceIntegrationAccountResponseAttributes, id: String, type: Datadog.OpenAIModelInferenceIntegrationAccountResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OpenAIModelInferenceIntegrationAccountResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OpenAIModelInferenceIntegrationAccountResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
