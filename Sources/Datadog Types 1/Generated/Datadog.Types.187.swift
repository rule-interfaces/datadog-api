public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentHealthHostIssue: Hashable, Sendable, JSON.Coded {
        public var category: String
        public var issueId: String
        public var issueName: String
        public var issueType: String

        public init(category: String, issueId: String, issueName: String, issueType: String) {
            self.category = category
            self.issueId = issueId
            self.issueName = issueName
            self.issueType = issueType
        }
    }
}
