public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreWeaveCloudIntegrationAccountUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.CoreWeaveCloudIntegrationAccountAPITokenAuthUpdate?
        public var dataflows: Datadog.CoreWeaveCloudIntegrationDataflowsRequest?
        public var name: String?
        public var settings: Datadog.CoreWeaveCloudIntegrationAccountSettingsUpdate?

        public init(
            authentication: Datadog.CoreWeaveCloudIntegrationAccountAPITokenAuthUpdate? = nil,
            dataflows: Datadog.CoreWeaveCloudIntegrationDataflowsRequest? = nil,
            name: String? = nil,
            settings: Datadog.CoreWeaveCloudIntegrationAccountSettingsUpdate? = nil
        ) {
            self.authentication = authentication
            self.dataflows = dataflows
            self.name = name
            self.settings = settings
        }
    }
}
