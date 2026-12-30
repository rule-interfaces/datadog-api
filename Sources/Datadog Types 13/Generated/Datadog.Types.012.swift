public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OktaAccount: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OktaAccountAttributes
        public let type: Datadog.OktaAccount.TypeValue
        public var id: String?

        public init(attributes: Datadog.OktaAccountAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .oktaAccounts
        }

        private init(attributes: Datadog.OktaAccountAttributes, type: Datadog.OktaAccount.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.OktaAccount.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OktaAccount {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oktaAccounts = "okta-accounts"
    }
}
