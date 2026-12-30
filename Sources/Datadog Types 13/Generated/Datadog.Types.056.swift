public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OktaAccountResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OktaAccountAttributes
        public var id: String
        public let type: Datadog.OktaAccountResponseData.TypeValue

        public init(attributes: Datadog.OktaAccountAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .oktaAccounts
        }

        private init(attributes: Datadog.OktaAccountAttributes, id: String, type: Datadog.OktaAccountResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OktaAccountResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OktaAccountResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oktaAccounts = "okta-accounts"
    }
}
