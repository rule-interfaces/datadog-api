public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentRuleQueryCondition: Hashable, Sendable, JSON.Coded {
        public var normalizedQuery: String?
        public var rawQuery: String?

        public init(normalizedQuery: String? = nil, rawQuery: String? = nil) {
            self.normalizedQuery = normalizedQuery
            self.rawQuery = rawQuery
        }
    }
}
