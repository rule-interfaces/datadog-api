public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnowflakeIntegrationAccountSettingsUpdate: Hashable, Sendable, JSON.Coded {
        public var snowflakeAccountIdentifier: String?
        public var username: String?

        public init(snowflakeAccountIdentifier: String? = nil, username: String? = nil) {
            self.snowflakeAccountIdentifier = snowflakeAccountIdentifier
            self.username = username
        }
    }
}
