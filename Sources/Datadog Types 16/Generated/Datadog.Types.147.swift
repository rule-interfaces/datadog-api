public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ElasticCloudIntegrationAccountUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.ElasticCloudIntegrationAccountBasicAuthUpdate?
        public var dataflows: Datadog.ElasticCloudIntegrationDataflowsRequest?
        public var name: String?
        public var settings: Datadog.ElasticCloudIntegrationAccountSettingsUpdate?

        public init(
            authentication: Datadog.ElasticCloudIntegrationAccountBasicAuthUpdate? = nil,
            dataflows: Datadog.ElasticCloudIntegrationDataflowsRequest? = nil,
            name: String? = nil,
            settings: Datadog.ElasticCloudIntegrationAccountSettingsUpdate? = nil
        ) {
            self.authentication = authentication
            self.dataflows = dataflows
            self.name = name
            self.settings = settings
        }
    }
}
