public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitHubCostsIntegrationAccountCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.GitHubCostsIntegrationAccountBearerTokenAuthRequest
        public var name: String
        public var settings: Datadog.GitHubCostsIntegrationAccountSettingsRequest

        public init(authentication: Datadog.GitHubCostsIntegrationAccountBearerTokenAuthRequest, name: String, settings: Datadog.GitHubCostsIntegrationAccountSettingsRequest) {
            self.authentication = authentication
            self.name = name
            self.settings = settings
        }
    }
}
