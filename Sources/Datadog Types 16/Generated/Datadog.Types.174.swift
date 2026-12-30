public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFindingNotificationRuleAttributes: Hashable, Sendable, JSON.Coded {
        public var aggregation: Datadog.FindingNotificationRuleAggregation
        public var name: String
        public var routing: Datadog.FindingNotificationRuleRouting
        public var rule: Datadog.FindingNotificationRuleScope
        public var enabled: Bool?

        public init(
            aggregation: Datadog.FindingNotificationRuleAggregation,
            name: String,
            routing: Datadog.FindingNotificationRuleRouting,
            rule: Datadog.FindingNotificationRuleScope,
            enabled: Bool? = nil
        ) {
            self.aggregation = aggregation
            self.name = name
            self.routing = routing
            self.rule = rule
            self.enabled = enabled
        }
    }
}
