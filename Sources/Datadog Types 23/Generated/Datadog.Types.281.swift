public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_21
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsAnalyticsListQuery: Hashable, Sendable, JSON.Coded {
        public var query: Datadog.ProductAnalyticsBaseQuery
        public var audienceFilters: Datadog.ProductAnalyticsAudienceFilters?
        public var columns: [String]?
        public var limit: Int64?
        public var sort: Datadog.ProductAnalyticsAnalyticsListSort?

        public init(
            query: Datadog.ProductAnalyticsBaseQuery,
            audienceFilters: Datadog.ProductAnalyticsAudienceFilters? = nil,
            columns: [String]? = nil,
            limit: Int64? = nil,
            sort: Datadog.ProductAnalyticsAnalyticsListSort? = nil
        ) {
            self.query = query
            self.audienceFilters = audienceFilters
            self.columns = columns
            self.limit = limit
            self.sort = sort
        }
    }
}
