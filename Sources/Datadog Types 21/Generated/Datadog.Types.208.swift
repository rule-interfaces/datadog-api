public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueImpactAttributes: Hashable, Sendable, JSON.Coded {
        public var accounts: Datadog.IssueImpactAccounts
        public var endpoints: Datadog.IssueImpactEndpoints
        public var errorCounts: Datadog.IssueImpactErrorCounts
        public var sessions: Datadog.IssueImpactSessions
        public var users: Datadog.IssueImpactUsers
        public var views: Datadog.IssueImpactViews

        public init(
            accounts: Datadog.IssueImpactAccounts,
            endpoints: Datadog.IssueImpactEndpoints,
            errorCounts: Datadog.IssueImpactErrorCounts,
            sessions: Datadog.IssueImpactSessions,
            users: Datadog.IssueImpactUsers,
            views: Datadog.IssueImpactViews
        ) {
            self.accounts = accounts
            self.endpoints = endpoints
            self.errorCounts = errorCounts
            self.sessions = sessions
            self.users = users
            self.views = views
        }
    }
}
