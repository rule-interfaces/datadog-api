public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListRulesResponseLinks: Hashable, Sendable, JSON.Coded {
        public var next: String?

        public init(next: String? = nil) {
            self.next = next
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListScorecardScoresMeta: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var limit: Int64?
        public var offset: Int64?
        public var total: Int64?

        public init(count: Int64? = nil, limit: Int64? = nil, offset: Int64? = nil, total: Int64? = nil) {
            self.count = count
            self.limit = limit
            self.offset = offset
            self.total = total
        }
    }
}
