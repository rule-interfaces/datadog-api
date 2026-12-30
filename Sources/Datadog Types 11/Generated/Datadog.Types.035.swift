import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FastlyAccountUpdateRequestData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.FastlyAccountUpdateRequestData.TypeValue.fastlyAccounts)
        public let type: Datadog.FastlyAccountUpdateRequestData.TypeValue
        public var attributes: Datadog.FastlyAccountUpdateRequestAttributes?

        public init(attributes: Datadog.FastlyAccountUpdateRequestAttributes? = nil) {
            self.attributes = attributes
            self.type = .fastlyAccounts
        }

        private init(type: Datadog.FastlyAccountUpdateRequestData.TypeValue, attributes: Datadog.FastlyAccountUpdateRequestAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.FastlyAccountUpdateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FastlyAccountUpdateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fastlyAccounts = "fastly-accounts"
    }
}
