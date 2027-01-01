public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SavedFilterTargetingRuleRequest: Hashable, Sendable, JSON.Coded {
        public var conditions: [Datadog.SavedFilterConditionRequest]

        public init(conditions: [Datadog.SavedFilterConditionRequest]) {
            self.conditions = conditions
        }
    }
}
