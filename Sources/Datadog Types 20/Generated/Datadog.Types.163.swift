public import Coder
public import Datadog_Types_1
public import Datadog_Types_16
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGateRuleEvaluationData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DeploymentGateRuleEvaluationAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.DeploymentGateRuleEvaluationData.TypeValue

        public init(attributes: Datadog.DeploymentGateRuleEvaluationAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .deploymentGateRuleEvaluation
        }

        private init(attributes: Datadog.DeploymentGateRuleEvaluationAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.DeploymentGateRuleEvaluationData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.DeploymentGateRuleEvaluationData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DeploymentGateRuleEvaluationData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deploymentGateRuleEvaluation = "deployment_gate_rule_evaluation"
    }
}
