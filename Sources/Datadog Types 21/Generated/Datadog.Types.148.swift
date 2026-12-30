public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_18
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NebiusCloudIntegrationAccountCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.NebiusCloudIntegrationAccountServiceAccountAuthRequest
        public var name: String
        public var settings: Datadog.NebiusCloudIntegrationAccountSettingsRequest
        public var dataflows: Datadog.NebiusCloudIntegrationDataflowsRequest?

        public init(
            authentication: Datadog.NebiusCloudIntegrationAccountServiceAccountAuthRequest,
            name: String,
            settings: Datadog.NebiusCloudIntegrationAccountSettingsRequest,
            dataflows: Datadog.NebiusCloudIntegrationDataflowsRequest? = nil
        ) {
            self.authentication = authentication
            self.name = name
            self.settings = settings
            self.dataflows = dataflows
        }
    }
}
