public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectColumnsConfigColumnsItemsSort: Hashable, Sendable, JSON.Coded {
        public var ascending: Bool?
        public var priority: Int64?

        public init(ascending: Bool? = nil, priority: Int64? = nil) {
            self.ascending = ascending
            self.priority = priority
        }
    }
}
