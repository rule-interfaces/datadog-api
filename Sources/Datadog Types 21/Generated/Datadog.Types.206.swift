public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueRelationships: Hashable, Sendable, JSON.Coded {
        public var assignee: Datadog.IssueAssigneeRelationship?
        public var bitsInvestigation: Datadog.IssueBitsInvestigationRelationship?
        public var `case`: Datadog.IssueCaseRelationship?
        public var lifecycle: Datadog.IssueLifecycleRelationship?
        public var pullRequests: Datadog.IssuePullRequestsRelationship?
        public var samples: Datadog.IssueSamplesRelationship?
        public var teamOwners: Datadog.IssueTeamOwnersRelationship?
        public var watches: Datadog.IssueWatchesRelationship?

        public init(
            assignee: Datadog.IssueAssigneeRelationship? = nil,
            bitsInvestigation: Datadog.IssueBitsInvestigationRelationship? = nil,
            case: Datadog.IssueCaseRelationship? = nil,
            lifecycle: Datadog.IssueLifecycleRelationship? = nil,
            pullRequests: Datadog.IssuePullRequestsRelationship? = nil,
            samples: Datadog.IssueSamplesRelationship? = nil,
            teamOwners: Datadog.IssueTeamOwnersRelationship? = nil,
            watches: Datadog.IssueWatchesRelationship? = nil
        ) {
            self.assignee = assignee
            self.bitsInvestigation = bitsInvestigation
            self.`case` = `case`
            self.lifecycle = lifecycle
            self.pullRequests = pullRequests
            self.samples = samples
            self.teamOwners = teamOwners
            self.watches = watches
        }
    }
}
