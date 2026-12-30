public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewFindingNotificationRuleAttributes: Hashable, Sendable, JSON.Coded {
        public var aggregation: Datadog.FindingNotificationRuleAggregation
        public var routing: Datadog.FindingNotificationRuleRouting
        public var rule: Datadog.FindingNotificationRuleScope
        public var name: String?

        public init(aggregation: Datadog.FindingNotificationRuleAggregation, routing: Datadog.FindingNotificationRuleRouting, rule: Datadog.FindingNotificationRuleScope, name: String? = nil) {
            self.aggregation = aggregation
            self.routing = routing
            self.rule = rule
            self.name = name
        }
    }
}
