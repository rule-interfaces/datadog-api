public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentHealthIssuesResponsePage: Hashable, Sendable, JSON.Coded {
        public var limit: Int64
        public var offset: Int64
        public var totalCount: Int64
        public var countsByIssueType: [String: Int64]?

        public init(limit: Int64, offset: Int64, totalCount: Int64, countsByIssueType: [String: Int64]? = nil) {
            self.limit = limit
            self.offset = offset
            self.totalCount = totalCount
            self.countsByIssueType = countsByIssueType
        }
    }
}
