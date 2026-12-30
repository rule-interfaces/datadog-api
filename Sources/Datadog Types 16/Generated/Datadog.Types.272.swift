public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGatesRuleResponse: Hashable, Sendable, JSON.Coded {
        public var dryRun: Bool?
        public var evidence: [Datadog.DeploymentGateRuleFailureEvidence]?
        public var name: String?
        public var reason: String?
        public var recommendation: Datadog.DeploymentGatesRuleRecommendation?
        public var relevantSignals: [String]?
        public var rootCause: [Datadog.DeploymentGatesRuleRootCause]?
        public var status: Datadog.DeploymentGatesRuleResponse.Status?

        public init(
            dryRun: Bool? = nil,
            evidence: [Datadog.DeploymentGateRuleFailureEvidence]? = nil,
            name: String? = nil,
            reason: String? = nil,
            recommendation: Datadog.DeploymentGatesRuleRecommendation? = nil,
            relevantSignals: [String]? = nil,
            rootCause: [Datadog.DeploymentGatesRuleRootCause]? = nil,
            status: Datadog.DeploymentGatesRuleResponse.Status? = nil
        ) {
            self.dryRun = dryRun
            self.evidence = evidence
            self.name = name
            self.reason = reason
            self.recommendation = recommendation
            self.relevantSignals = relevantSignals
            self.rootCause = rootCause
            self.status = status
        }
    }
}

extension Datadog.DeploymentGatesRuleResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "pass": .pass
            case "fail": .fail
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .pass: "pass"
        case .fail: "fail"
        case .other(let value): value
        }
    }
}

extension Datadog.DeploymentGatesRuleResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case pass
        case fail
        case other(String)
    }
}
