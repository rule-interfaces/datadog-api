public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_21
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentNotificationRuleArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.IncidentNotificationRuleResponseData]
        public var included: [Datadog.IncidentNotificationRuleIncludedItems]?
        public var meta: Datadog.IncidentNotificationRuleArrayMeta?

        public init(data: [Datadog.IncidentNotificationRuleResponseData], included: [Datadog.IncidentNotificationRuleIncludedItems]? = nil, meta: Datadog.IncidentNotificationRuleArrayMeta? = nil) {
            self.data = data
            self.included = included
            self.meta = meta
        }
    }
}
