public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomDestinationHttpDestinationAuthBasic: Hashable, Sendable, JSON.Coded {
        public var password: String
        public let type: Datadog.CustomDestinationHttpDestinationAuthBasic.TypeValue
        public var username: String

        public init(password: String, username: String) {
            self.password = password
            self.username = username
            self.type = .basic
        }

        private init(password: String, type: Datadog.CustomDestinationHttpDestinationAuthBasic.TypeValue, username: String) {
            self.password = password
            self.type = type
            self.username = username
        }
    }
}

extension Datadog.CustomDestinationHttpDestinationAuthBasic.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CustomDestinationHttpDestinationAuthBasic {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case basic
    }
}
