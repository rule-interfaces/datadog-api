public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGatesEvaluationResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var evaluationId: String

        public init(evaluationId: String) {
            self.evaluationId = evaluationId
        }
    }
}
