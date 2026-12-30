public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnCallPageDataRelationships: Hashable, Sendable, JSON.Coded {
        public var author: Datadog.OnCallPageAuthorRelationship?
        public var closedBy: Datadog.OnCallPageAuthorRelationship?
        public var jiraIssue: Datadog.OnCallPageJiraIssueRelationship?
        public var links: Datadog.OnCallPageLinksRelationship?
        public var responders: Datadog.OnCallPageRespondersRelationship?
        public var scheduledAction: Datadog.OnCallPageScheduledActionRelationship?
        public var serviceNowIncident: Datadog.OnCallPageServiceNowIncidentRelationship?
        public var target: Datadog.OnCallPageTargetRelationship?
        public var teamRoutingRule: Datadog.OnCallPageTeamRoutingRuleRelationship?

        public init(
            author: Datadog.OnCallPageAuthorRelationship? = nil,
            closedBy: Datadog.OnCallPageAuthorRelationship? = nil,
            jiraIssue: Datadog.OnCallPageJiraIssueRelationship? = nil,
            links: Datadog.OnCallPageLinksRelationship? = nil,
            responders: Datadog.OnCallPageRespondersRelationship? = nil,
            scheduledAction: Datadog.OnCallPageScheduledActionRelationship? = nil,
            serviceNowIncident: Datadog.OnCallPageServiceNowIncidentRelationship? = nil,
            target: Datadog.OnCallPageTargetRelationship? = nil,
            teamRoutingRule: Datadog.OnCallPageTeamRoutingRuleRelationship? = nil
        ) {
            self.author = author
            self.closedBy = closedBy
            self.jiraIssue = jiraIssue
            self.links = links
            self.responders = responders
            self.scheduledAction = scheduledAction
            self.serviceNowIncident = serviceNowIncident
            self.target = target
            self.teamRoutingRule = teamRoutingRule
        }
    }
}
