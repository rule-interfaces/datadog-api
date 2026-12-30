public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_21
public import Datadog_Types_24
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsFormulaRetentionQuery: Hashable, Sendable, JSON.Coded {
        public var compute: Datadog.ProductAnalyticsRetentionCompute
        public var search: Datadog.ProductAnalyticsRetentionSearch
        public var computationScope: Datadog.ProductAnalyticsRetentionScope?
        public var groupBy: [Datadog.ProductAnalyticsRetentionGroupBy]?

        public init(
            compute: Datadog.ProductAnalyticsRetentionCompute,
            search: Datadog.ProductAnalyticsRetentionSearch,
            computationScope: Datadog.ProductAnalyticsRetentionScope? = nil,
            groupBy: [Datadog.ProductAnalyticsRetentionGroupBy]? = nil
        ) {
            self.compute = compute
            self.search = search
            self.computationScope = computationScope
            self.groupBy = groupBy
        }
    }
}
