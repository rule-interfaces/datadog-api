public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EscalationPolicyUserAttributes: Hashable, Sendable, JSON.Coded {
        public var color: String?
        public var email: String?
        public var name: String?
        public var status: Datadog.EscalationPolicyUserAttributes.Status?

        public init(color: String? = nil, email: String? = nil, name: String? = nil, status: Datadog.EscalationPolicyUserAttributes.Status? = nil) {
            self.color = color
            self.email = email
            self.name = name
            self.status = status
        }
    }
}

extension Datadog.EscalationPolicyUserAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "deactivated": .deactivated
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .deactivated: "deactivated"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Datadog.EscalationPolicyUserAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case deactivated
        case pending
        case other(String)
    }
}
