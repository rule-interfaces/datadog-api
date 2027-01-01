public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsBasicAuthNTLM: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.SyntheticsBasicAuthNTLM.TypeValue
        public var domain: String?
        public var password: String?
        public var username: String?
        public var workstation: String?

        public init(domain: String? = nil, password: String? = nil, username: String? = nil, workstation: String? = nil) {
            self.domain = domain
            self.password = password
            self.username = username
            self.workstation = workstation
            self.type = .ntlm
        }

        private init(type: Datadog.SyntheticsBasicAuthNTLM.TypeValue, domain: String?, password: String?, username: String?, workstation: String?) {
            self.type = type
            self.domain = domain
            self.password = password
            self.username = username
            self.workstation = workstation
        }
    }
}

extension Datadog.SyntheticsBasicAuthNTLM.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsBasicAuthNTLM {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ntlm
    }
}
