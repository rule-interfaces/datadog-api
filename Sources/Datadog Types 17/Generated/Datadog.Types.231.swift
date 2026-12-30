public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindingNotificationRuleAttributes: Hashable, Sendable, JSON.Coded {
        public var aggregation: Datadog.FindingNotificationRuleAggregation
        public var createdAt: Int64
        public var createdBy: Datadog.FindingNotificationRuleUser
        public var enabled: Bool
        public var modifiedAt: Int64
        public var modifiedBy: Datadog.FindingNotificationRuleUser
        public var name: String
        public var routing: Datadog.FindingNotificationRuleRouting
        public var rule: Datadog.FindingNotificationRuleScope

        public init(
            aggregation: Datadog.FindingNotificationRuleAggregation,
            createdAt: Int64,
            createdBy: Datadog.FindingNotificationRuleUser,
            enabled: Bool,
            modifiedAt: Int64,
            modifiedBy: Datadog.FindingNotificationRuleUser,
            name: String,
            routing: Datadog.FindingNotificationRuleRouting,
            rule: Datadog.FindingNotificationRuleScope
        ) {
            self.aggregation = aggregation
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.enabled = enabled
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.name = name
            self.routing = routing
            self.rule = rule
        }
    }
}
