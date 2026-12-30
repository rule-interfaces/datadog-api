public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnowflakeIntegrationAccountUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.SnowflakeIntegrationAccountPrivateKeyAuthUpdate?
        public var dataflows: Datadog.SnowflakeIntegrationDataflowsRequest?
        public var name: String?
        public var settings: Datadog.SnowflakeIntegrationAccountSettingsUpdate?

        public init(
            authentication: Datadog.SnowflakeIntegrationAccountPrivateKeyAuthUpdate? = nil,
            dataflows: Datadog.SnowflakeIntegrationDataflowsRequest? = nil,
            name: String? = nil,
            settings: Datadog.SnowflakeIntegrationAccountSettingsUpdate? = nil
        ) {
            self.authentication = authentication
            self.dataflows = dataflows
            self.name = name
            self.settings = settings
        }
    }
}
