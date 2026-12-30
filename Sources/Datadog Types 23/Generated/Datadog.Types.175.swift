public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGatesEvaluationResultResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DeploymentGatesEvaluationResultResponseAttributes
        public var id: String
        public let type: Datadog.DeploymentGatesEvaluationResultResponseData.TypeValue

        public init(attributes: Datadog.DeploymentGatesEvaluationResultResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .deploymentGatesEvaluationResultResponse
        }

        private init(attributes: Datadog.DeploymentGatesEvaluationResultResponseAttributes, id: String, type: Datadog.DeploymentGatesEvaluationResultResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.DeploymentGatesEvaluationResultResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DeploymentGatesEvaluationResultResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deploymentGatesEvaluationResultResponse = "deployment_gates_evaluation_result_response"
    }
}
