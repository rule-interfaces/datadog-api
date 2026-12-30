public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EscalationPolicyUpdateRequestDataAttributesStepsItems: Hashable, Sendable, JSON.Coded {
        public var targets: [Datadog.EscalationPolicyStepTarget]
        public var assignment: Datadog.EscalationPolicyUpdateRequestDataAttributesStepsItems.Assignment?
        public var escalateAfterSeconds: Int64?
        public var id: String?

        public init(
            targets: [Datadog.EscalationPolicyStepTarget],
            assignment: Datadog.EscalationPolicyUpdateRequestDataAttributesStepsItems.Assignment? = nil,
            escalateAfterSeconds: Int64? = nil,
            id: String? = nil
        ) {
            self.targets = targets
            self.assignment = assignment
            self.escalateAfterSeconds = escalateAfterSeconds
            self.id = id
        }
    }
}

extension Datadog.EscalationPolicyUpdateRequestDataAttributesStepsItems.Assignment {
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

extension Datadog.EscalationPolicyUpdateRequestDataAttributesStepsItems {
    public enum Assignment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case roundRobin
        case other(String)
    }
}
