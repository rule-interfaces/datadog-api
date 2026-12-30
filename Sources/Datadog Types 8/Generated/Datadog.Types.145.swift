public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsBasicAuthDigest: Hashable, Sendable, JSON.Coded {
        public var password: String
        public let type: Datadog.SyntheticsBasicAuthDigest.TypeValue
        public var username: String

        public init(password: String, username: String) {
            self.password = password
            self.username = username
            self.type = .digest
        }

        private init(password: String, type: Datadog.SyntheticsBasicAuthDigest.TypeValue, username: String) {
            self.password = password
            self.type = type
            self.username = username
        }
    }
}

extension Datadog.SyntheticsBasicAuthDigest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsBasicAuthDigest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case digest
    }
}
