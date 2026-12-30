public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreWeaveCloudIntegrationAccountCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.CoreWeaveCloudIntegrationAccountAPITokenAuthRequest
        public var name: String
        public var settings: Datadog.CoreWeaveCloudIntegrationAccountSettingsRequest
        public var dataflows: Datadog.CoreWeaveCloudIntegrationDataflowsRequest?

        public init(
            authentication: Datadog.CoreWeaveCloudIntegrationAccountAPITokenAuthRequest,
            name: String,
            settings: Datadog.CoreWeaveCloudIntegrationAccountSettingsRequest,
            dataflows: Datadog.CoreWeaveCloudIntegrationDataflowsRequest? = nil
        ) {
            self.authentication = authentication
            self.name = name
            self.settings = settings
            self.dataflows = dataflows
        }
    }
}
