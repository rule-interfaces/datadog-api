public import Coder
public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_2
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGateRuleEvaluationAttributes: Hashable, Sendable, JSON.Coded {
        public var configuration: Datadog.DeploymentGateRuleEvaluationConfiguration
        public var dryRun: Bool
        public var env: String
        public var evaluationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var failures: Datadog.DeploymentGateRuleFailures
        public var gateDryRun: Bool
        public var gateEvaluationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var identifier: String
        public var name: String
        public var reason: String
        public var service: String
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: Datadog.DeploymentGateRuleEvaluationAttributes.Status
        public var type: Datadog.DeploymentGateRuleEvaluationAttributes.TypeValue
        public var version: String
        public var durationSeconds: Int64?
        public var finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var gateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var primaryTag: String?
        public var ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            configuration: Datadog.DeploymentGateRuleEvaluationConfiguration,
            dryRun: Bool,
            env: String,
            evaluationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            failures: Datadog.DeploymentGateRuleFailures,
            gateDryRun: Bool,
            gateEvaluationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            identifier: String,
            name: String,
            reason: String,
            service: String,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Datadog.DeploymentGateRuleEvaluationAttributes.Status,
            type: Datadog.DeploymentGateRuleEvaluationAttributes.TypeValue,
            version: String,
            durationSeconds: Int64? = nil,
            finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            gateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            primaryTag: String? = nil,
            ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.configuration = configuration
            self.dryRun = dryRun
            self.env = env
            self.evaluationId = evaluationId
            self.failures = failures
            self.gateDryRun = gateDryRun
            self.gateEvaluationId = gateEvaluationId
            self.identifier = identifier
            self.name = name
            self.reason = reason
            self.service = service
            self.startedAt = startedAt
            self.status = status
            self.type = type
            self.version = version
            self.durationSeconds = durationSeconds
            self.finishedAt = finishedAt
            self.gateId = gateId
            self.primaryTag = primaryTag
            self.ruleId = ruleId
        }
    }
}

extension Datadog.DeploymentGateRuleEvaluationAttributes.Status {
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

extension Datadog.DeploymentGateRuleEvaluationAttributes.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "monitor": .monitor
            case "faulty_deployment_detection": .faultyDeploymentDetection
            case "bits_deployment_analysis": .bitsDeploymentAnalysis
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .monitor: "monitor"
        case .faultyDeploymentDetection: "faulty_deployment_detection"
        case .bitsDeploymentAnalysis: "bits_deployment_analysis"
        case .other(let value): value
        }
    }
}

extension Datadog.DeploymentGateRuleEvaluationAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case pass
        case fail
        case other(String)
    }
}

extension Datadog.DeploymentGateRuleEvaluationAttributes {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case monitor
        case faultyDeploymentDetection
        case bitsDeploymentAnalysis
        case other(String)
    }
}
