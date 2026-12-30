public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueImpactedAccountsAttributes: Hashable, Sendable, JSON.Coded {
        public var accounts: [Datadog.IssueImpactedAccount]
        public var distinctCount: Int64
        public var errorCount: Int64
        public var segments: [Datadog.IssueImpactedSegment]
        public var segmentsUnavailable: Bool
        public var truncated: Bool

        public init(accounts: [Datadog.IssueImpactedAccount], distinctCount: Int64, errorCount: Int64, segments: [Datadog.IssueImpactedSegment], segmentsUnavailable: Bool, truncated: Bool) {
            self.accounts = accounts
            self.distinctCount = distinctCount
            self.errorCount = errorCount
            self.segments = segments
            self.segmentsUnavailable = segmentsUnavailable
            self.truncated = truncated
        }
    }
}
