public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitHubCostsIntegrationAccountUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.GitHubCostsIntegrationAccountBearerTokenAuthUpdate?
        public var name: String?
        public var settings: Datadog.GitHubCostsIntegrationAccountSettingsUpdate?

        public init(authentication: Datadog.GitHubCostsIntegrationAccountBearerTokenAuthUpdate? = nil, name: String? = nil, settings: Datadog.GitHubCostsIntegrationAccountSettingsUpdate? = nil) {
            self.authentication = authentication
            self.name = name
            self.settings = settings
        }
    }
}
