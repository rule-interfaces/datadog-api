public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseNotificationRuleAttributes: Hashable, Sendable, JSON.Coded {
        public var isEnabled: Bool?
        public var query: String?
        public var recipients: [Datadog.CaseNotificationRuleRecipient]?
        public var triggers: [Datadog.CaseNotificationRuleTrigger]?

        public init(isEnabled: Bool? = nil, query: String? = nil, recipients: [Datadog.CaseNotificationRuleRecipient]? = nil, triggers: [Datadog.CaseNotificationRuleTrigger]? = nil) {
            self.isEnabled = isEnabled
            self.query = query
            self.recipients = recipients
            self.triggers = triggers
        }
    }
}
