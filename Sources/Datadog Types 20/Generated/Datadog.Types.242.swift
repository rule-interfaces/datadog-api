public import Coder
public import Datadog_Types_1
public import Datadog_Types_16
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGatesEvaluationResultResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var dryRun: Bool
        public var evaluationId: String
        public var evaluationUrl: String
        public var gateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var gateStatus: Datadog.DeploymentGatesEvaluationResultResponseAttributes.GateStatus
        public var rules: [Datadog.DeploymentGatesRuleResponse]

        public init(
            dryRun: Bool,
            evaluationId: String,
            evaluationUrl: String,
            gateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            gateStatus: Datadog.DeploymentGatesEvaluationResultResponseAttributes.GateStatus,
            rules: [Datadog.DeploymentGatesRuleResponse]
        ) {
            self.dryRun = dryRun
            self.evaluationId = evaluationId
            self.evaluationUrl = evaluationUrl
            self.gateId = gateId
            self.gateStatus = gateStatus
            self.rules = rules
        }
    }
}

extension Datadog.DeploymentGatesEvaluationResultResponseAttributes.GateStatus {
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

extension Datadog.DeploymentGatesEvaluationResultResponseAttributes {
    public enum GateStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case pass
        case fail
        case other(String)
    }
}
