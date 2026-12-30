public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EscalationPolicyCreateRequestDataAttributesStepsItems: Hashable, Sendable, JSON.Coded {
        public var targets: [Datadog.EscalationPolicyStepTarget]
        public var assignment: Datadog.EscalationPolicyCreateRequestDataAttributesStepsItems.Assignment?
        public var escalateAfterSeconds: Int64?

        public init(targets: [Datadog.EscalationPolicyStepTarget], assignment: Datadog.EscalationPolicyCreateRequestDataAttributesStepsItems.Assignment? = nil, escalateAfterSeconds: Int64? = nil) {
            self.targets = targets
            self.assignment = assignment
            self.escalateAfterSeconds = escalateAfterSeconds
        }
    }
}

extension Datadog.EscalationPolicyCreateRequestDataAttributesStepsItems.Assignment {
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

extension Datadog.EscalationPolicyCreateRequestDataAttributesStepsItems {
    public enum Assignment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case roundRobin
        case other(String)
    }
}
