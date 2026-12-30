public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetingRuleRequest: Hashable, Sendable, JSON.Coded {
        public var conditions: [Datadog.ConditionRequest]

        public init(conditions: [Datadog.ConditionRequest]) {
            self.conditions = conditions
        }
    }
}
