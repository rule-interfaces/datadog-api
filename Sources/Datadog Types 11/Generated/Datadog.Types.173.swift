public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EscalationPolicyUser: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.EscalationPolicyUser.TypeValue
        public var attributes: Datadog.EscalationPolicyUserAttributes?
        public var id: String?

        public init(attributes: Datadog.EscalationPolicyUserAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .users
        }

        private init(type: Datadog.EscalationPolicyUser.TypeValue, attributes: Datadog.EscalationPolicyUserAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.EscalationPolicyUser.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.EscalationPolicyUser {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case users
    }
}
