public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseViewCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var projectId: String
        public var query: String
        public var npRuleId: String?

        public init(name: String, projectId: String, query: String, npRuleId: String? = nil) {
            self.name = name
            self.projectId = projectId
            self.query = query
            self.npRuleId = npRuleId
        }
    }
}
