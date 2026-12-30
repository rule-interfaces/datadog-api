public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagIndexingRuleMetricMatch: Hashable, Sendable, JSON.Coded {
        public var isQueried: Bool?
        public var notQueried: Bool?
        public var notUsedInAssets: Bool?
        public var queriedWindowSeconds: Int64?
        public var usedInAssets: Bool?

        public init(isQueried: Bool? = nil, notQueried: Bool? = nil, notUsedInAssets: Bool? = nil, queriedWindowSeconds: Int64? = nil, usedInAssets: Bool? = nil) {
            self.isQueried = isQueried
            self.notQueried = notQueried
            self.notUsedInAssets = notUsedInAssets
            self.queriedWindowSeconds = queriedWindowSeconds
            self.usedInAssets = usedInAssets
        }
    }
}
