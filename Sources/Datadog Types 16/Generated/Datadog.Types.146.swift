public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ElasticCloudIntegrationAccountCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.ElasticCloudIntegrationAccountBasicAuthRequest
        public var name: String
        public var settings: Datadog.ElasticCloudIntegrationAccountSettingsRequest
        public var dataflows: Datadog.ElasticCloudIntegrationDataflowsRequest?

        public init(
            authentication: Datadog.ElasticCloudIntegrationAccountBasicAuthRequest,
            name: String,
            settings: Datadog.ElasticCloudIntegrationAccountSettingsRequest,
            dataflows: Datadog.ElasticCloudIntegrationDataflowsRequest? = nil
        ) {
            self.authentication = authentication
            self.name = name
            self.settings = settings
            self.dataflows = dataflows
        }
    }
}
