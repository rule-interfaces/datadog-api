public import Coder
public import Datadog_Types_1
public import Datadog_Types_2
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGatesEvaluationResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DeploymentGatesEvaluationResponseAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.DeploymentGatesEvaluationResponseData.TypeValue

        public init(attributes: Datadog.DeploymentGatesEvaluationResponseAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .deploymentGatesEvaluationResponse
        }

        private init(attributes: Datadog.DeploymentGatesEvaluationResponseAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.DeploymentGatesEvaluationResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.DeploymentGatesEvaluationResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DeploymentGatesEvaluationResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deploymentGatesEvaluationResponse = "deployment_gates_evaluation_response"
    }
}
