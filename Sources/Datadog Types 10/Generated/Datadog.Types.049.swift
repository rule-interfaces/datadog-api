public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareAccountCreateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CloudflareAccountCreateRequestAttributes
        public let type: Datadog.CloudflareAccountCreateRequestData.TypeValue

        public init(attributes: Datadog.CloudflareAccountCreateRequestAttributes) {
            self.attributes = attributes
            self.type = .cloudflareAccounts
        }

        private init(attributes: Datadog.CloudflareAccountCreateRequestAttributes, type: Datadog.CloudflareAccountCreateRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CloudflareAccountCreateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CloudflareAccountCreateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cloudflareAccounts = "cloudflare-accounts"
    }
}
