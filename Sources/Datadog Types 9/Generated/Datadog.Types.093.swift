public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureOpenAIIntegrationAccountCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.AzureOpenAIIntegrationAccountBearerTokenAuthRequest
        public var name: String
        public var settings: Datadog.AzureOpenAIIntegrationAccountSettingsRequest

        public init(authentication: Datadog.AzureOpenAIIntegrationAccountBearerTokenAuthRequest, name: String, settings: Datadog.AzureOpenAIIntegrationAccountSettingsRequest) {
            self.authentication = authentication
            self.name = name
            self.settings = settings
        }
    }
}
