public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_16
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabricksIntegrationAccountCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.DatabricksIntegrationAccountAuthenticationRequest
        public var name: String
        public var settings: Datadog.DatabricksIntegrationAccountSettingsRequest
        public var dataflows: Datadog.DatabricksIntegrationDataflowsRequest?

        public init(
            authentication: Datadog.DatabricksIntegrationAccountAuthenticationRequest,
            name: String,
            settings: Datadog.DatabricksIntegrationAccountSettingsRequest,
            dataflows: Datadog.DatabricksIntegrationDataflowsRequest? = nil
        ) {
            self.authentication = authentication
            self.name = name
            self.settings = settings
            self.dataflows = dataflows
        }
    }
}
