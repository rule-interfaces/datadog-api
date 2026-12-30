public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_18
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NebiusCloudIntegrationAccountResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var settings: Datadog.NebiusCloudIntegrationAccountSettingsResponse
        public var authentication: Datadog.NebiusCloudIntegrationAccountServiceAccountAuthResponse?
        public var dataflows: Datadog.NebiusCloudIntegrationDataflowsResponse?

        public init(
            name: String,
            settings: Datadog.NebiusCloudIntegrationAccountSettingsResponse,
            authentication: Datadog.NebiusCloudIntegrationAccountServiceAccountAuthResponse? = nil,
            dataflows: Datadog.NebiusCloudIntegrationDataflowsResponse? = nil
        ) {
            self.name = name
            self.settings = settings
            self.authentication = authentication
            self.dataflows = dataflows
        }
    }
}
