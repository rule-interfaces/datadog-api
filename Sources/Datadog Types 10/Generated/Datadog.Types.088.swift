public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudCostAccount: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CloudCostAccountAttributes
        public var id: String
        public let type: Datadog.CloudCostAccount.TypeValue

        public init(attributes: Datadog.CloudCostAccountAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .cloudAccount
        }

        private init(attributes: Datadog.CloudCostAccountAttributes, id: String, type: Datadog.CloudCostAccount.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CloudCostAccount.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CloudCostAccount {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cloudAccount = "cloud_account"
    }
}
