public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FastlyAccountResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FastlyAccounResponseAttributes
        public var id: String
        public let type: Datadog.FastlyAccountResponseData.TypeValue

        public init(attributes: Datadog.FastlyAccounResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .fastlyAccounts
        }

        private init(attributes: Datadog.FastlyAccounResponseAttributes, id: String, type: Datadog.FastlyAccountResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.FastlyAccountResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FastlyAccountResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fastlyAccounts = "fastly-accounts"
    }
}
