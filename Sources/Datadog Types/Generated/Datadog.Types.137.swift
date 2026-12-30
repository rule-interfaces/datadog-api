public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_18
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsRetentionListQuery: Hashable, Sendable, JSON.Coded {
        public var computationScope: Datadog.ProductAnalyticsRetentionCellScope
        public var search: Datadog.ProductAnalyticsRetentionSearch
        public var columns: [Datadog.ProductAnalyticsRetentionListColumn]?
        public var limit: Int64?

        public init(
            computationScope: Datadog.ProductAnalyticsRetentionCellScope,
            search: Datadog.ProductAnalyticsRetentionSearch,
            columns: [Datadog.ProductAnalyticsRetentionListColumn]? = nil,
            limit: Int64? = nil
        ) {
            self.computationScope = computationScope
            self.search = search
            self.columns = columns
            self.limit = limit
        }
    }
}
