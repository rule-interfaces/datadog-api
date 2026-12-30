public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGatesRuleRecommendation: Hashable, Sendable, JSON.Coded {
        public var action: Datadog.DeploymentGatesRuleRecommendation.Action
        public var rationale: String

        public init(action: Datadog.DeploymentGatesRuleRecommendation.Action, rationale: String) {
            self.action = action
            self.rationale = rationale
        }
    }
}

extension Datadog.DeploymentGatesRuleRecommendation.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rollback": .rollback
            case "roll_forward": .rollForward
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rollback: "rollback"
        case .rollForward: "roll_forward"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Datadog.DeploymentGatesRuleRecommendation {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rollback
        case rollForward
        case none
        case other(String)
    }
}
