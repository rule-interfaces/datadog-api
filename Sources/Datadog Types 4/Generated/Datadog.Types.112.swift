public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuesSearchResultAttributes: Hashable, Sendable, JSON.Coded {
        public var impactedSessions: Int64?
        public var impactedUsers: Int64?
        public var totalCount: Int64?

        public init(impactedSessions: Int64? = nil, impactedUsers: Int64? = nil, totalCount: Int64? = nil) {
            self.impactedSessions = impactedSessions
            self.impactedUsers = impactedUsers
            self.totalCount = totalCount
        }
    }
}
