public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareAccountResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CloudflareAccountResponseAttributes
        public var id: String
        public let type: Datadog.CloudflareAccountResponseData.TypeValue

        public init(attributes: Datadog.CloudflareAccountResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .cloudflareAccounts
        }

        private init(attributes: Datadog.CloudflareAccountResponseAttributes, id: String, type: Datadog.CloudflareAccountResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CloudflareAccountResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CloudflareAccountResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cloudflareAccounts = "cloudflare-accounts"
    }
}
