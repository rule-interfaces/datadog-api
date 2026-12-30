public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_21
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsAnalyticsQuery: Hashable, Sendable, JSON.Coded {
        public var compute: Datadog.ProductAnalyticsCompute
        public var query: Datadog.ProductAnalyticsBaseQuery
        public var audienceFilters: Datadog.ProductAnalyticsAudienceFilters?
        public var groupBy: [Datadog.ProductAnalyticsGroupBy]?
        public var indexes: [String]?

        public init(
            compute: Datadog.ProductAnalyticsCompute,
            query: Datadog.ProductAnalyticsBaseQuery,
            audienceFilters: Datadog.ProductAnalyticsAudienceFilters? = nil,
            groupBy: [Datadog.ProductAnalyticsGroupBy]? = nil,
            indexes: [String]? = nil
        ) {
            self.compute = compute
            self.query = query
            self.audienceFilters = audienceFilters
            self.groupBy = groupBy
            self.indexes = indexes
        }
    }
}
