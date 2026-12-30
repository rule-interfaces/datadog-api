public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_18
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NebiusCloudIntegrationAccountUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.NebiusCloudIntegrationAccountServiceAccountAuthUpdate?
        public var dataflows: Datadog.NebiusCloudIntegrationDataflowsRequest?
        public var name: String?
        public var settings: Datadog.NebiusCloudIntegrationAccountSettingsUpdate?

        public init(
            authentication: Datadog.NebiusCloudIntegrationAccountServiceAccountAuthUpdate? = nil,
            dataflows: Datadog.NebiusCloudIntegrationDataflowsRequest? = nil,
            name: String? = nil,
            settings: Datadog.NebiusCloudIntegrationAccountSettingsUpdate? = nil
        ) {
            self.authentication = authentication
            self.dataflows = dataflows
            self.name = name
            self.settings = settings
        }
    }
}
