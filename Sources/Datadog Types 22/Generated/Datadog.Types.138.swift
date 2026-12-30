public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnowflakeIntegrationAccountCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.SnowflakeIntegrationAccountPrivateKeyAuthRequest
        public var name: String
        public var settings: Datadog.SnowflakeIntegrationAccountSettingsRequest
        public var dataflows: Datadog.SnowflakeIntegrationDataflowsRequest?

        public init(
            authentication: Datadog.SnowflakeIntegrationAccountPrivateKeyAuthRequest,
            name: String,
            settings: Datadog.SnowflakeIntegrationAccountSettingsRequest,
            dataflows: Datadog.SnowflakeIntegrationDataflowsRequest? = nil
        ) {
            self.authentication = authentication
            self.name = name
            self.settings = settings
            self.dataflows = dataflows
        }
    }
}
