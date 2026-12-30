public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorNotificationRuleAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var bundleConfig: Datadog.MonitorNotificationRuleBundleConfig?
        public var conditionalRecipients: Datadog.MonitorNotificationRuleConditionalRecipients?
        public var dynamicRecipients: Datadog.MonitorNotificationRuleDynamicRecipients?
        public var filter: Datadog.MonitorNotificationRuleFilter?
        public var recipients: [String]?
        public var ruleOptions: Datadog.MonitorNotificationRuleOptions?

        public init(
            name: String,
            bundleConfig: Datadog.MonitorNotificationRuleBundleConfig? = nil,
            conditionalRecipients: Datadog.MonitorNotificationRuleConditionalRecipients? = nil,
            dynamicRecipients: Datadog.MonitorNotificationRuleDynamicRecipients? = nil,
            filter: Datadog.MonitorNotificationRuleFilter? = nil,
            recipients: [String]? = nil,
            ruleOptions: Datadog.MonitorNotificationRuleOptions? = nil
        ) {
            self.name = name
            self.bundleConfig = bundleConfig
            self.conditionalRecipients = conditionalRecipients
            self.dynamicRecipients = dynamicRecipients
            self.filter = filter
            self.recipients = recipients
            self.ruleOptions = ruleOptions
        }
    }
}
