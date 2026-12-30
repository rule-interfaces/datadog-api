public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareGlobalAPITokenUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CloudflareGlobalAPITokenUpdate.TypeValue
        public var authEmail: Datadog.CloudflareGlobalAPITokenUpdateAuthEmail?
        public var globalApiKey: Datadog.CloudflareGlobalAPITokenUpdateGlobalApiKey?

        public init(authEmail: Datadog.CloudflareGlobalAPITokenUpdateAuthEmail? = nil, globalApiKey: Datadog.CloudflareGlobalAPITokenUpdateGlobalApiKey? = nil) {
            self.authEmail = authEmail
            self.globalApiKey = globalApiKey
            self.type = .cloudflareGlobalApiToken
        }

        private init(
            type: Datadog.CloudflareGlobalAPITokenUpdate.TypeValue,
            authEmail: Datadog.CloudflareGlobalAPITokenUpdateAuthEmail?,
            globalApiKey: Datadog.CloudflareGlobalAPITokenUpdateGlobalApiKey?
        ) {
            self.type = type
            self.authEmail = authEmail
            self.globalApiKey = globalApiKey
        }
    }
}

extension Datadog.CloudflareGlobalAPITokenUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CloudflareGlobalAPITokenUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cloudflareGlobalApiToken = "CloudflareGlobalAPIToken"
    }
}
