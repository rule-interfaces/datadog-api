public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIModelInferenceIntegrationAccountCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.OpenAIModelInferenceIntegrationAccountBearerTokenAuthRequest
        public var name: String
        public var settings: Datadog.OpenAIModelInferenceIntegrationAccountSettingsRequest
        public var dataflows: Datadog.OpenAIModelInferenceIntegrationDataflowsRequest?

        public init(
            authentication: Datadog.OpenAIModelInferenceIntegrationAccountBearerTokenAuthRequest,
            name: String,
            settings: Datadog.OpenAIModelInferenceIntegrationAccountSettingsRequest,
            dataflows: Datadog.OpenAIModelInferenceIntegrationDataflowsRequest? = nil
        ) {
            self.authentication = authentication
            self.name = name
            self.settings = settings
            self.dataflows = dataflows
        }
    }
}
