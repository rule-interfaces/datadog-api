public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EscalationPolicyStepAttributes: Hashable, Sendable, JSON.Coded {
        public var assignment: Datadog.EscalationPolicyStepAttributes.Assignment?
        public var escalateAfterSeconds: Int64?

        public init(assignment: Datadog.EscalationPolicyStepAttributes.Assignment? = nil, escalateAfterSeconds: Int64? = nil) {
            self.assignment = assignment
            self.escalateAfterSeconds = escalateAfterSeconds
        }
    }
}

extension Datadog.EscalationPolicyStepAttributes.Assignment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "round-robin": .roundRobin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .roundRobin: "round-robin"
        case .other(let value): value
        }
    }
}

extension Datadog.EscalationPolicyStepAttributes {
    public enum Assignment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case roundRobin
        case other(String)
    }
}
