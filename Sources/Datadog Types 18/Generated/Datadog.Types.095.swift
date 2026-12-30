public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAICodexIntegrationAccountCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.OpenAICodexIntegrationAccountBearerTokenAuthRequest
        public var name: String
        public var settings: Datadog.OpenAICodexIntegrationAccountSettingsRequest
        public var dataflows: Datadog.OpenAICodexIntegrationDataflowsRequest?

        public init(
            authentication: Datadog.OpenAICodexIntegrationAccountBearerTokenAuthRequest,
            name: String,
            settings: Datadog.OpenAICodexIntegrationAccountSettingsRequest,
            dataflows: Datadog.OpenAICodexIntegrationDataflowsRequest? = nil
        ) {
            self.authentication = authentication
            self.name = name
            self.settings = settings
            self.dataflows = dataflows
        }
    }
}
