import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OktaAccountUpdateRequestData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.OktaAccountUpdateRequestData.TypeValue.oktaAccounts)
        public let type: Datadog.OktaAccountUpdateRequestData.TypeValue
        public var attributes: Datadog.OktaAccountUpdateRequestAttributes?

        public init(attributes: Datadog.OktaAccountUpdateRequestAttributes? = nil) {
            self.attributes = attributes
            self.type = .oktaAccounts
        }

        private init(type: Datadog.OktaAccountUpdateRequestData.TypeValue, attributes: Datadog.OktaAccountUpdateRequestAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.OktaAccountUpdateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OktaAccountUpdateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oktaAccounts = "okta-accounts"
    }
}
