public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EscalationPolicyStepTargetConfigSchedule: Hashable, Sendable, JSON.Coded {
        public var position: Datadog.EscalationPolicyStepTargetConfigSchedule.Position?

        public init(position: Datadog.EscalationPolicyStepTargetConfigSchedule.Position? = nil) {
            self.position = position
        }
    }
}

extension Datadog.EscalationPolicyStepTargetConfigSchedule.Position {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "previous": .previous
            case "current": .current
            case "next": .next
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .previous: "previous"
        case .current: "current"
        case .next: "next"
        case .other(let value): value
        }
    }
}

extension Datadog.EscalationPolicyStepTargetConfigSchedule {
    public enum Position: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case previous
        case current
        case next
        case other(String)
    }
}
