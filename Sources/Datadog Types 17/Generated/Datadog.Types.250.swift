public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsTargetingRule: Hashable, Sendable, JSON.Coded {
        public var conditions: [Datadog.ExperimentsTargetingRuleCondition]

        public init(conditions: [Datadog.ExperimentsTargetingRuleCondition]) {
            self.conditions = conditions
        }
    }
}
