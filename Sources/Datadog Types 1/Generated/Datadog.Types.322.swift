public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AIGuardScfwMatchedRule: Hashable, Sendable, JSON.Coded {
        public var outcome: Datadog.AIGuardScfwMatchedRule.Outcome
        public var rule: String

        public init(outcome: Datadog.AIGuardScfwMatchedRule.Outcome, rule: String) {
            self.outcome = outcome
            self.rule = rule
        }
    }
}

extension Datadog.AIGuardScfwMatchedRule.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW": .allow
            case "WARN": .warn
            case "BLOCK": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "ALLOW"
        case .warn: "WARN"
        case .block: "BLOCK"
        case .other(let value): value
        }
    }
}

extension Datadog.AIGuardScfwMatchedRule {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case warn
        case block
        case other(String)
    }
}
