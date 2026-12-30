public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_16
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabricksIntegrationAccountUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.DatabricksIntegrationAccountAuthenticationUpdate?
        public var dataflows: Datadog.DatabricksIntegrationDataflowsRequest?
        public var name: String?
        public var settings: Datadog.DatabricksIntegrationAccountSettingsUpdate?

        public init(
            authentication: Datadog.DatabricksIntegrationAccountAuthenticationUpdate? = nil,
            dataflows: Datadog.DatabricksIntegrationDataflowsRequest? = nil,
            name: String? = nil,
            settings: Datadog.DatabricksIntegrationAccountSettingsUpdate? = nil
        ) {
            self.authentication = authentication
            self.dataflows = dataflows
            self.name = name
            self.settings = settings
        }
    }
}
