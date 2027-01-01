public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnowflakeIntegrationAccountPrivateKeyAuthResponse: Hashable, Sendable, JSON.Coded {
        public let authType: Datadog.SnowflakeIntegrationAccountPrivateKeyAuthResponse.AuthType
        public var privateKeyName: String

        public init(privateKeyName: String) {
            self.privateKeyName = privateKeyName
            self.authType = .snowflakePrivateKey
        }

        private init(authType: Datadog.SnowflakeIntegrationAccountPrivateKeyAuthResponse.AuthType, privateKeyName: String) {
            self.authType = authType
            self.privateKeyName = privateKeyName
        }
    }
}

extension Datadog.SnowflakeIntegrationAccountPrivateKeyAuthResponse.AuthType {
    public var description: String { rawValue }
}

extension Datadog.SnowflakeIntegrationAccountPrivateKeyAuthResponse {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case snowflakePrivateKey = "snowflake_private_key"
    }
}
