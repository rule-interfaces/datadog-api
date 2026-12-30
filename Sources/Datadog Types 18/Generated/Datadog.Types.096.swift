public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAICodexIntegrationAccountUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.OpenAICodexIntegrationAccountBearerTokenAuthUpdate?
        public var dataflows: Datadog.OpenAICodexIntegrationDataflowsRequest?
        public var name: String?
        public var settings: Datadog.OpenAICodexIntegrationAccountSettingsUpdate?

        public init(
            authentication: Datadog.OpenAICodexIntegrationAccountBearerTokenAuthUpdate? = nil,
            dataflows: Datadog.OpenAICodexIntegrationDataflowsRequest? = nil,
            name: String? = nil,
            settings: Datadog.OpenAICodexIntegrationAccountSettingsUpdate? = nil
        ) {
            self.authentication = authentication
            self.dataflows = dataflows
            self.name = name
            self.settings = settings
        }
    }
}
