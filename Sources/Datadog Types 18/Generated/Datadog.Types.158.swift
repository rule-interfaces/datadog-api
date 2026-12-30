public import Coder
public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_5
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorNotificationRuleResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var bundleConfig: Datadog.MonitorNotificationRuleBundleConfig?
        public var conditionalRecipients: Datadog.MonitorNotificationRuleConditionalRecipients?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dynamicRecipients: Datadog.MonitorNotificationRuleDynamicRecipients?
        public var filter: Datadog.MonitorNotificationRuleFilter?
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var recipients: [String]?
        public var ruleOptions: Datadog.MonitorNotificationRuleOptions?
        @Rest
        public var additional: [String: JSON]

        public init(
            bundleConfig: Datadog.MonitorNotificationRuleBundleConfig? = nil,
            conditionalRecipients: Datadog.MonitorNotificationRuleConditionalRecipients? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dynamicRecipients: Datadog.MonitorNotificationRuleDynamicRecipients? = nil,
            filter: Datadog.MonitorNotificationRuleFilter? = nil,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            recipients: [String]? = nil,
            ruleOptions: Datadog.MonitorNotificationRuleOptions? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.bundleConfig = bundleConfig
            self.conditionalRecipients = conditionalRecipients
            self.created = created
            self.dynamicRecipients = dynamicRecipients
            self.filter = filter
            self.modified = modified
            self.name = name
            self.recipients = recipients
            self.ruleOptions = ruleOptions
            self.additional = additional
        }
    }
}
