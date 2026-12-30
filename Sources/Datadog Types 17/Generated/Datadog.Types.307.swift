public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HTTPToken: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: Datadog.HTTPToken.TypeValue
        public var value: Datadog.HTTPTokenValue

        public init(name: String, value: Datadog.HTTPTokenValue) {
            self.name = name
            self.value = value
            self.type = .secret
        }

        private init(name: String, type: Datadog.HTTPToken.TypeValue, value: Datadog.HTTPTokenValue) {
            self.name = name
            self.type = type
            self.value = value
        }
    }
}

extension Datadog.HTTPToken.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.HTTPToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case secret = "SECRET"
    }
}
