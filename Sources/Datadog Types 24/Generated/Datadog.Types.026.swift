public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGatesEvaluationResultResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DeploymentGatesEvaluationResultResponseData?

        public init(data: Datadog.DeploymentGatesEvaluationResultResponseData? = nil) {
            self.data = data
        }
    }
}
