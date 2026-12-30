public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGateEvaluationListMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.DeploymentGateEvaluationPage

        public init(page: Datadog.DeploymentGateEvaluationPage) {
            self.page = page
        }
    }
}
