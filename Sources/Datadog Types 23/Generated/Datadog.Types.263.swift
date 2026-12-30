public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDeploymentRulesResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var rules: [Datadog.DeploymentRuleResponseDataAttributes]?

        public init(rules: [Datadog.DeploymentRuleResponseDataAttributes]? = nil) {
            self.rules = rules
        }
    }
}
