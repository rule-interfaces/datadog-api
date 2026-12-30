public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AIGuardScfwPackageFinding: Hashable, Sendable, JSON.Coded {
        public var ecosystem: String
        public var name: String
        public var outcome: Datadog.AIGuardScfwPackageFinding.Outcome
        public var version: String
        public var matchedRules: [Datadog.AIGuardScfwMatchedRule]?

        public init(ecosystem: String, name: String, outcome: Datadog.AIGuardScfwPackageFinding.Outcome, version: String, matchedRules: [Datadog.AIGuardScfwMatchedRule]? = nil) {
            self.ecosystem = ecosystem
            self.name = name
            self.outcome = outcome
            self.version = version
            self.matchedRules = matchedRules
        }
    }
}

extension Datadog.AIGuardScfwPackageFinding.Outcome {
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

extension Datadog.AIGuardScfwPackageFinding {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case warn
        case block
        case other(String)
    }
}
