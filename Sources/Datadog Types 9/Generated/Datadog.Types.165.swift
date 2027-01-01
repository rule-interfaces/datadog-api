public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureOpenAIIntegrationAccountResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var settings: Datadog.AzureOpenAIIntegrationAccountSettingsResponse
        public var authentication: Datadog.AzureOpenAIIntegrationAccountBearerTokenAuthResponse?

        public init(name: String, settings: Datadog.AzureOpenAIIntegrationAccountSettingsResponse, authentication: Datadog.AzureOpenAIIntegrationAccountBearerTokenAuthResponse? = nil) {
            self.name = name
            self.settings = settings
            self.authentication = authentication
        }
    }
}
