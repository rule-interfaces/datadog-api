public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueImpactedUsersAttributes: Hashable, Sendable, JSON.Coded {
        public var distinctCount: Int64
        public var errorCount: Int64
        public var segments: [Datadog.IssueImpactedSegment]
        public var segmentsUnavailable: Bool
        public var truncated: Bool
        public var users: [Datadog.IssueImpactedUser]

        public init(distinctCount: Int64, errorCount: Int64, segments: [Datadog.IssueImpactedSegment], segmentsUnavailable: Bool, truncated: Bool, users: [Datadog.IssueImpactedUser]) {
            self.distinctCount = distinctCount
            self.errorCount = errorCount
            self.segments = segments
            self.segmentsUnavailable = segmentsUnavailable
            self.truncated = truncated
            self.users = users
        }
    }
}
