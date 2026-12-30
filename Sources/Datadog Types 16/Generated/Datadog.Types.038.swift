public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGateEvaluationsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.DeploymentGateEvaluationData]
        public var meta: Datadog.DeploymentGateEvaluationListMeta

        public init(data: [Datadog.DeploymentGateEvaluationData], meta: Datadog.DeploymentGateEvaluationListMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
