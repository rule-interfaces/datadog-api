public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemporaryGrantRequestDecisionAttributes: Hashable, Sendable, JSON.Coded {
        public var decision: Datadog.TemporaryGrantRequestDecisionAttributes.Decision

        public init(decision: Datadog.TemporaryGrantRequestDecisionAttributes.Decision) {
            self.decision = decision
        }
    }
}

extension Datadog.TemporaryGrantRequestDecisionAttributes.Decision {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "denied": .denied
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .denied: "denied"
        case .other(let value): value
        }
    }
}

extension Datadog.TemporaryGrantRequestDecisionAttributes {
    public enum Decision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case denied
        case other(String)
    }
}
