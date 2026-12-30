public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnowflakeIntegrationAccountResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var settings: Datadog.SnowflakeIntegrationAccountSettingsResponse
        public var authentication: Datadog.SnowflakeIntegrationAccountPrivateKeyAuthResponse?
        public var dataflows: Datadog.SnowflakeIntegrationDataflowsResponse?

        public init(
            name: String,
            settings: Datadog.SnowflakeIntegrationAccountSettingsResponse,
            authentication: Datadog.SnowflakeIntegrationAccountPrivateKeyAuthResponse? = nil,
            dataflows: Datadog.SnowflakeIntegrationDataflowsResponse? = nil
        ) {
            self.name = name
            self.settings = settings
            self.authentication = authentication
            self.dataflows = dataflows
        }
    }
}
