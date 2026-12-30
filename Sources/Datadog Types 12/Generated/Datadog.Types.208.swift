public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorNotificationRuleConditionalRecipients: Hashable, Sendable, JSON.Coded {
        public var conditions: [Datadog.MonitorNotificationRuleCondition]
        public var fallbackRecipients: [String]?

        public init(conditions: [Datadog.MonitorNotificationRuleCondition], fallbackRecipients: [String]? = nil) {
            self.conditions = conditions
            self.fallbackRecipients = fallbackRecipients
        }
    }
}
