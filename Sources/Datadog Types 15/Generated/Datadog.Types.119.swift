public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamNotificationRuleAttributes: Hashable, Sendable, JSON.Coded {
        public var email: Datadog.TeamNotificationRuleAttributesEmail?
        public var msTeams: Datadog.TeamNotificationRuleAttributesMsTeams?
        public var pagerduty: Datadog.TeamNotificationRuleAttributesPagerduty?
        public var servicenow: Datadog.TeamNotificationRuleAttributesServiceNow?
        public var slack: Datadog.TeamNotificationRuleAttributesSlack?

        public init(
            email: Datadog.TeamNotificationRuleAttributesEmail? = nil,
            msTeams: Datadog.TeamNotificationRuleAttributesMsTeams? = nil,
            pagerduty: Datadog.TeamNotificationRuleAttributesPagerduty? = nil,
            servicenow: Datadog.TeamNotificationRuleAttributesServiceNow? = nil,
            slack: Datadog.TeamNotificationRuleAttributesSlack? = nil
        ) {
            self.email = email
            self.msTeams = msTeams
            self.pagerduty = pagerduty
            self.servicenow = servicenow
            self.slack = slack
        }
    }
}
