public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagIndexingRuleOrderAttributes: Hashable, Sendable, JSON.Coded {
        public var ruleIds: [String]?

        public init(ruleIds: [String]? = nil) {
            self.ruleIds = ruleIds
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagIndexingRulesResponseMeta: Hashable, Sendable, JSON.Coded {
        public var total: Int64?

        public init(total: Int64? = nil) {
            self.total = total
        }
    }
}
