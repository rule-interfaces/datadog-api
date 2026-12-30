import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareAccountUpdateRequestData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.CloudflareAccountUpdateRequestData.TypeValue.cloudflareAccounts)
        public let type: Datadog.CloudflareAccountUpdateRequestData.TypeValue
        public var attributes: Datadog.CloudflareAccountUpdateRequestAttributes?

        public init(attributes: Datadog.CloudflareAccountUpdateRequestAttributes? = nil) {
            self.attributes = attributes
            self.type = .cloudflareAccounts
        }

        private init(type: Datadog.CloudflareAccountUpdateRequestData.TypeValue, attributes: Datadog.CloudflareAccountUpdateRequestAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.CloudflareAccountUpdateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CloudflareAccountUpdateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cloudflareAccounts = "cloudflare-accounts"
    }
}
