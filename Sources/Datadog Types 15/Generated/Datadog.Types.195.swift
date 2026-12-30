public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AIGuardScfwFindings: Hashable, Sendable, JSON.Coded {
        public var recommendedAction: Datadog.AIGuardScfwFindings.RecommendedAction
        public var packages: [Datadog.AIGuardScfwPackageFinding]?

        public init(recommendedAction: Datadog.AIGuardScfwFindings.RecommendedAction, packages: [Datadog.AIGuardScfwPackageFinding]? = nil) {
            self.recommendedAction = recommendedAction
            self.packages = packages
        }
    }
}

extension Datadog.AIGuardScfwFindings.RecommendedAction {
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

extension Datadog.AIGuardScfwFindings {
    public enum RecommendedAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case warn
        case block
        case other(String)
    }
}
