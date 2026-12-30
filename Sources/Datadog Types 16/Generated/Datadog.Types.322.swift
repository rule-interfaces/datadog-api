public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareGlobalAPIToken: Hashable, Sendable, JSON.Coded {
        public var authEmail: Datadog.CloudflareGlobalAPITokenAuthEmail
        public var globalApiKey: Datadog.CloudflareGlobalAPITokenGlobalApiKey
        public let type: Datadog.CloudflareGlobalAPIToken.TypeValue

        public init(authEmail: Datadog.CloudflareGlobalAPITokenAuthEmail, globalApiKey: Datadog.CloudflareGlobalAPITokenGlobalApiKey) {
            self.authEmail = authEmail
            self.globalApiKey = globalApiKey
            self.type = .cloudflareGlobalApiToken
        }

        private init(authEmail: Datadog.CloudflareGlobalAPITokenAuthEmail, globalApiKey: Datadog.CloudflareGlobalAPITokenGlobalApiKey, type: Datadog.CloudflareGlobalAPIToken.TypeValue) {
            self.authEmail = authEmail
            self.globalApiKey = globalApiKey
            self.type = type
        }
    }
}

extension Datadog.CloudflareGlobalAPIToken.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CloudflareGlobalAPIToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cloudflareGlobalApiToken = "CloudflareGlobalAPIToken"
    }
}
