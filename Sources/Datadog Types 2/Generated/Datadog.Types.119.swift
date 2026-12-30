public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct DeploymentGateEvaluationAttributes: Hashable, Sendable, JSON.Coded {
        public var dryRun: Bool
        public var env: String
        public var evaluationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var identifier: String
        public var service: String
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: Datadog.DeploymentGateEvaluationAttributes.Status
        public var version: String
        public var durationSeconds: Int64?
        public var finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var gateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            dryRun: Bool,
            env: String,
            evaluationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            identifier: String,
            service: String,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Datadog.DeploymentGateEvaluationAttributes.Status,
            version: String,
            durationSeconds: Int64? = nil,
            finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            gateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.dryRun = dryRun
            self.env = env
            self.evaluationId = evaluationId
            self.identifier = identifier
            self.service = service
            self.startedAt = startedAt
            self.status = status
            self.version = version
            self.durationSeconds = durationSeconds
            self.finishedAt = finishedAt
            self.gateId = gateId
        }
    }
}

extension Datadog.DeploymentGateEvaluationAttributes.Status {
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

extension Datadog.DeploymentGateEvaluationAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case pass
        case fail
        case other(String)
    }
}
