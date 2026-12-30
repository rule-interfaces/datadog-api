public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareAPITokenUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CloudflareAPITokenUpdate.TypeValue
        public var apiToken: Datadog.CloudflareAPITokenUpdateApiToken?

        public init(apiToken: Datadog.CloudflareAPITokenUpdateApiToken? = nil) {
            self.apiToken = apiToken
            self.type = .cloudflareApiToken
        }

        private init(type: Datadog.CloudflareAPITokenUpdate.TypeValue, apiToken: Datadog.CloudflareAPITokenUpdateApiToken?) {
            self.type = type
            self.apiToken = apiToken
        }
    }
}

extension Datadog.CloudflareAPITokenUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CloudflareAPITokenUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cloudflareApiToken = "CloudflareAPIToken"
    }
}
