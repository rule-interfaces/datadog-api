public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseViewUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var npRuleId: String?
        public var query: String?

        public init(name: String? = nil, npRuleId: String? = nil, query: String? = nil) {
            self.name = name
            self.npRuleId = npRuleId
            self.query = query
        }
    }
}
