public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagIndexingRuleDynamicTags: Hashable, Sendable, JSON.Coded {
        public var excludeNotQueriedWindowSeconds: Int64?
        public var excludeNotUsedInAssets: Bool?

        public init(excludeNotQueriedWindowSeconds: Int64? = nil, excludeNotUsedInAssets: Bool? = nil) {
            self.excludeNotQueriedWindowSeconds = excludeNotQueriedWindowSeconds
            self.excludeNotUsedInAssets = excludeNotUsedInAssets
        }
    }
}
