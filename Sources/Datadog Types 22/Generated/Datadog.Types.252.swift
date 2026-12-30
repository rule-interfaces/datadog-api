public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareIntegration: Hashable, Sendable, JSON.Coded {
        public var credentials: Datadog.CloudflareCredentials
        public let type: Datadog.CloudflareIntegration.TypeValue

        public init(credentials: Datadog.CloudflareCredentials) {
            self.credentials = credentials
            self.type = .cloudflare
        }

        private init(credentials: Datadog.CloudflareCredentials, type: Datadog.CloudflareIntegration.TypeValue) {
            self.credentials = credentials
            self.type = type
        }
    }
}

extension Datadog.CloudflareIntegration.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CloudflareIntegration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cloudflare = "Cloudflare"
    }
}
