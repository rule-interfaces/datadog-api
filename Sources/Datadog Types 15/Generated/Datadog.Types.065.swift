public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsPrivateLocationSecrets: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.SyntheticsPrivateLocationSecretsAuthentication?
        public var configDecryption: Datadog.SyntheticsPrivateLocationSecretsConfigDecryption?

        public init(authentication: Datadog.SyntheticsPrivateLocationSecretsAuthentication? = nil, configDecryption: Datadog.SyntheticsPrivateLocationSecretsConfigDecryption? = nil) {
            self.authentication = authentication
            self.configDecryption = configDecryption
        }
    }
}
