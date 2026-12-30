public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIModelInferenceIntegrationAccountResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var settings: Datadog.OpenAIModelInferenceIntegrationAccountSettingsResponse
        public var authentication: Datadog.OpenAIModelInferenceIntegrationAccountBearerTokenAuthResponse?
        public var dataflows: Datadog.OpenAIModelInferenceIntegrationDataflowsResponse?

        public init(
            name: String,
            settings: Datadog.OpenAIModelInferenceIntegrationAccountSettingsResponse,
            authentication: Datadog.OpenAIModelInferenceIntegrationAccountBearerTokenAuthResponse? = nil,
            dataflows: Datadog.OpenAIModelInferenceIntegrationDataflowsResponse? = nil
        ) {
            self.name = name
            self.settings = settings
            self.authentication = authentication
            self.dataflows = dataflows
        }
    }
}
