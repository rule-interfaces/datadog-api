public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIModelInferenceIntegrationAccountUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.OpenAIModelInferenceIntegrationAccountBearerTokenAuthUpdate?
        public var dataflows: Datadog.OpenAIModelInferenceIntegrationDataflowsRequest?
        public var name: String?
        public var settings: Datadog.OpenAIModelInferenceIntegrationAccountSettingsUpdate?

        public init(
            authentication: Datadog.OpenAIModelInferenceIntegrationAccountBearerTokenAuthUpdate? = nil,
            dataflows: Datadog.OpenAIModelInferenceIntegrationDataflowsRequest? = nil,
            name: String? = nil,
            settings: Datadog.OpenAIModelInferenceIntegrationAccountSettingsUpdate? = nil
        ) {
            self.authentication = authentication
            self.dataflows = dataflows
            self.name = name
            self.settings = settings
        }
    }
}
