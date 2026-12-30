public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DemVariantResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DemVariantResponseData

        public init(data: Datadog.DemVariantResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGateRuleEvaluationsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.DeploymentGateRuleEvaluationData]
        public var meta: Datadog.DeploymentGateEvaluationListMeta

        public init(data: [Datadog.DeploymentGateRuleEvaluationData], meta: Datadog.DeploymentGateEvaluationListMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
