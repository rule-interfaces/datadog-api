public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateFindingNotificationRuleAttributes: Hashable, Sendable, JSON.Coded {
        public var aggregation: Datadog.FindingNotificationRuleAggregation
        public var enabled: Bool
        public var name: String
        public var routing: Datadog.FindingNotificationRuleRouting
        public var rule: Datadog.FindingNotificationRuleScope

        public init(aggregation: Datadog.FindingNotificationRuleAggregation, enabled: Bool, name: String, routing: Datadog.FindingNotificationRuleRouting, rule: Datadog.FindingNotificationRuleScope) {
            self.aggregation = aggregation
            self.enabled = enabled
            self.name = name
            self.routing = routing
            self.rule = rule
        }
    }
}
