public import Coder
public import Datadog_Types_1
public import Datadog_Types_2
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGateEvaluationData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DeploymentGateEvaluationAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.DeploymentGateEvaluationData.TypeValue

        public init(attributes: Datadog.DeploymentGateEvaluationAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .deploymentGateEvaluation
        }

        private init(attributes: Datadog.DeploymentGateEvaluationAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.DeploymentGateEvaluationData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.DeploymentGateEvaluationData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DeploymentGateEvaluationData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deploymentGateEvaluation = "deployment_gate_evaluation"
    }
}
