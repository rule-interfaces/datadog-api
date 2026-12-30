public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAICodexIntegrationAccountResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var settings: Datadog.OpenAICodexIntegrationAccountSettingsResponse
        public var authentication: Datadog.OpenAICodexIntegrationAccountBearerTokenAuthResponse?
        public var dataflows: Datadog.OpenAICodexIntegrationDataflowsResponse?

        public init(
            name: String,
            settings: Datadog.OpenAICodexIntegrationAccountSettingsResponse,
            authentication: Datadog.OpenAICodexIntegrationAccountBearerTokenAuthResponse? = nil,
            dataflows: Datadog.OpenAICodexIntegrationDataflowsResponse? = nil
        ) {
            self.name = name
            self.settings = settings
            self.authentication = authentication
            self.dataflows = dataflows
        }
    }
}
