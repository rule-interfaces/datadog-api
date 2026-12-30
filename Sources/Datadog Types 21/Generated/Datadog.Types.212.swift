public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitHubCostsIntegrationAccountResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var settings: Datadog.GitHubCostsIntegrationAccountSettingsResponse
        public var authentication: Datadog.GitHubCostsIntegrationAccountBearerTokenAuthResponse?
        public var dataflows: Datadog.GitHubCostsIntegrationDataflowsResponse?

        public init(
            name: String,
            settings: Datadog.GitHubCostsIntegrationAccountSettingsResponse,
            authentication: Datadog.GitHubCostsIntegrationAccountBearerTokenAuthResponse? = nil,
            dataflows: Datadog.GitHubCostsIntegrationDataflowsResponse? = nil
        ) {
            self.name = name
            self.settings = settings
            self.authentication = authentication
            self.dataflows = dataflows
        }
    }
}
