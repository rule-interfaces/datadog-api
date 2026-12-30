public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnowflakeIntegrationAccountSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var snowflakeAccountIdentifier: String
        public var username: String

        public init(snowflakeAccountIdentifier: String, username: String) {
            self.snowflakeAccountIdentifier = snowflakeAccountIdentifier
            self.username = username
        }
    }
}
