public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FastlyAccountCreateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FastlyAccountCreateRequestAttributes
        public let type: Datadog.FastlyAccountCreateRequestData.TypeValue

        public init(attributes: Datadog.FastlyAccountCreateRequestAttributes) {
            self.attributes = attributes
            self.type = .fastlyAccounts
        }

        private init(attributes: Datadog.FastlyAccountCreateRequestAttributes, type: Datadog.FastlyAccountCreateRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.FastlyAccountCreateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FastlyAccountCreateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fastlyAccounts = "fastly-accounts"
    }
}
