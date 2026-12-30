public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGatesEvaluationRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DeploymentGatesEvaluationRequestAttributes
        public let type: Datadog.DeploymentGatesEvaluationRequestData.TypeValue

        public init(attributes: Datadog.DeploymentGatesEvaluationRequestAttributes) {
            self.attributes = attributes
            self.type = .deploymentGatesEvaluationRequest
        }

        private init(attributes: Datadog.DeploymentGatesEvaluationRequestAttributes, type: Datadog.DeploymentGatesEvaluationRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.DeploymentGatesEvaluationRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DeploymentGatesEvaluationRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deploymentGatesEvaluationRequest = "deployment_gates_evaluation_request"
    }
}
