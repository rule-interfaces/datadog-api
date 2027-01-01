import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsBasicAuthWeb: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SyntheticsBasicAuthWeb.TypeValue.web)
        public let type: Datadog.SyntheticsBasicAuthWeb.TypeValue
        public var password: String?
        public var username: String?

        public init(password: String? = nil, username: String? = nil) {
            self.password = password
            self.username = username
            self.type = .web
        }

        private init(type: Datadog.SyntheticsBasicAuthWeb.TypeValue, password: String?, username: String?) {
            self.type = type
            self.password = password
            self.username = username
        }
    }
}

extension Datadog.SyntheticsBasicAuthWeb.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsBasicAuthWeb {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case web
    }
}
