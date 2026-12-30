public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIModelInferenceIntegrationAccountCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OpenAIModelInferenceIntegrationAccountCreateAttributes
        public let type: Datadog.OpenAIModelInferenceIntegrationAccountCreateData.TypeValue

        public init(attributes: Datadog.OpenAIModelInferenceIntegrationAccountCreateAttributes) {
            self.attributes = attributes
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.OpenAIModelInferenceIntegrationAccountCreateAttributes, type: Datadog.OpenAIModelInferenceIntegrationAccountCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.OpenAIModelInferenceIntegrationAccountCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OpenAIModelInferenceIntegrationAccountCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
