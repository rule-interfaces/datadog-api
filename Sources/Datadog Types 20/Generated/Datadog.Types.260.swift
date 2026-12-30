public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ElasticCloudIntegrationAccountResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var settings: Datadog.ElasticCloudIntegrationAccountSettingsResponse
        public var authentication: Datadog.ElasticCloudIntegrationAccountBasicAuthResponse?
        public var dataflows: Datadog.ElasticCloudIntegrationDataflowsResponse?

        @inline(never)
        public init(
            name: String,
            settings: Datadog.ElasticCloudIntegrationAccountSettingsResponse,
            authentication: Datadog.ElasticCloudIntegrationAccountBasicAuthResponse? = nil,
            dataflows: Datadog.ElasticCloudIntegrationDataflowsResponse? = nil
        ) {
            self.name = name
            self.settings = settings
            self.authentication = authentication
            self.dataflows = dataflows
        }
    }
}
