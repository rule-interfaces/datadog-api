public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_16
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabricksIntegrationAccountResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var settings: Datadog.DatabricksIntegrationAccountSettingsResponse
        public var authentication: Datadog.DatabricksIntegrationAccountAuthenticationResponse?
        public var dataflows: Datadog.DatabricksIntegrationDataflowsResponse?

        public init(
            name: String,
            settings: Datadog.DatabricksIntegrationAccountSettingsResponse,
            authentication: Datadog.DatabricksIntegrationAccountAuthenticationResponse? = nil,
            dataflows: Datadog.DatabricksIntegrationDataflowsResponse? = nil
        ) {
            self.name = name
            self.settings = settings
            self.authentication = authentication
            self.dataflows = dataflows
        }
    }
}
