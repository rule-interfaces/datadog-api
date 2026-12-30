public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareAPIToken: Hashable, Sendable, JSON.Coded {
        public var apiToken: Datadog.CloudflareAPITokenApiToken
        public let type: Datadog.CloudflareAPIToken.TypeValue

        public init(apiToken: Datadog.CloudflareAPITokenApiToken) {
            self.apiToken = apiToken
            self.type = .cloudflareApiToken
        }

        private init(apiToken: Datadog.CloudflareAPITokenApiToken, type: Datadog.CloudflareAPIToken.TypeValue) {
            self.apiToken = apiToken
            self.type = type
        }
    }
}

extension Datadog.CloudflareAPIToken.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CloudflareAPIToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cloudflareApiToken = "CloudflareAPIToken"
    }
}
