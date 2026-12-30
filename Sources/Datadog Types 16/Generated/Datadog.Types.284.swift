public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EscalationPolicyStepTarget: Hashable, Sendable, JSON.Coded {
        public var config: Datadog.EscalationPolicyStepTargetConfig?
        public var id: String?
        public var type: Datadog.EscalationPolicyStepTarget.TypeValue?

        public init(config: Datadog.EscalationPolicyStepTargetConfig? = nil, id: String? = nil, type: Datadog.EscalationPolicyStepTarget.TypeValue? = nil) {
            self.config = config
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.EscalationPolicyStepTarget.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "users": .users
            case "schedules": .schedules
            case "teams": .teams
            case "agent": .agent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .users: "users"
        case .schedules: "schedules"
        case .teams: "teams"
        case .agent: "agent"
        case .other(let value): value
        }
    }
}

extension Datadog.EscalationPolicyStepTarget {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case users
        case schedules
        case teams
        case agent
        case other(String)
    }
}
