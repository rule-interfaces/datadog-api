public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureOpenAIIntegrationAccountUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.AzureOpenAIIntegrationAccountBearerTokenAuthUpdate?
        public var name: String?
        public var settings: Datadog.AzureOpenAIIntegrationAccountSettingsUpdate?

        public init(authentication: Datadog.AzureOpenAIIntegrationAccountBearerTokenAuthUpdate? = nil, name: String? = nil, settings: Datadog.AzureOpenAIIntegrationAccountSettingsUpdate? = nil) {
            self.authentication = authentication
            self.name = name
            self.settings = settings
        }
    }
}
