public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnowflakeIntegrationAccountPrivateKeyAuthUpdate: Hashable, Sendable, JSON.Coded {
        public let authType: Datadog.SnowflakeIntegrationAccountPrivateKeyAuthUpdate.AuthType
        public var privateKey: String?
        public var privateKeyName: String?
        public var privateKeyPassphrase: String?

        public init(privateKey: String? = nil, privateKeyName: String? = nil, privateKeyPassphrase: String? = nil) {
            self.privateKey = privateKey
            self.privateKeyName = privateKeyName
            self.privateKeyPassphrase = privateKeyPassphrase
            self.authType = .snowflakePrivateKey
        }

        private init(authType: Datadog.SnowflakeIntegrationAccountPrivateKeyAuthUpdate.AuthType, privateKey: String?, privateKeyName: String?, privateKeyPassphrase: String?) {
            self.authType = authType
            self.privateKey = privateKey
            self.privateKeyName = privateKeyName
            self.privateKeyPassphrase = privateKeyPassphrase
        }
    }
}

extension Datadog.SnowflakeIntegrationAccountPrivateKeyAuthUpdate.AuthType {
    public var description: String { rawValue }
}

extension Datadog.SnowflakeIntegrationAccountPrivateKeyAuthUpdate {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case snowflakePrivateKey = "snowflake_private_key"
    }
}
