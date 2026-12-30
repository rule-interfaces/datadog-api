public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareIntegrationUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CloudflareIntegrationUpdate.TypeValue
        public var credentials: Datadog.CloudflareCredentialsUpdate?

        public init(credentials: Datadog.CloudflareCredentialsUpdate? = nil) {
            self.credentials = credentials
            self.type = .cloudflare
        }

        private init(type: Datadog.CloudflareIntegrationUpdate.TypeValue, credentials: Datadog.CloudflareCredentialsUpdate?) {
            self.type = type
            self.credentials = credentials
        }
    }
}

extension Datadog.CloudflareIntegrationUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CloudflareIntegrationUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cloudflare = "Cloudflare"
    }
}
