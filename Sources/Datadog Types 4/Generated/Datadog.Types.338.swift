public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueImpactViewCounts: Hashable, Sendable, JSON.Coded {
        public var accounts: Int64
        public var sessions: Int64
        public var users: Int64
        public var views: Int64

        public init(accounts: Int64, sessions: Int64, users: Int64, views: Int64) {
            self.accounts = accounts
            self.sessions = sessions
            self.users = users
            self.views = views
        }
    }
}
