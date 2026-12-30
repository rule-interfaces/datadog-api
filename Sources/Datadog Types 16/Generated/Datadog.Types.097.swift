public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseNotificationRuleCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var recipients: [Datadog.CaseNotificationRuleRecipient]
        public var triggers: [Datadog.CaseNotificationRuleTrigger]
        public var isEnabled: Bool?
        public var query: String?

        public init(recipients: [Datadog.CaseNotificationRuleRecipient], triggers: [Datadog.CaseNotificationRuleTrigger], isEnabled: Bool? = nil, query: String? = nil) {
            self.recipients = recipients
            self.triggers = triggers
            self.isEnabled = isEnabled
            self.query = query
        }
    }
}
