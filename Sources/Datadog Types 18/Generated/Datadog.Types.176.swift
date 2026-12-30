public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsSankeySearch: Hashable, Sendable, JSON.Coded {
        public var audienceFilters: Datadog.ProductAnalyticsAudienceFilters?
        public var joinKeys: Datadog.ProductAnalyticsJoinKeys?
        public var query: String?

        public init(audienceFilters: Datadog.ProductAnalyticsAudienceFilters? = nil, joinKeys: Datadog.ProductAnalyticsJoinKeys? = nil, query: String? = nil) {
            self.audienceFilters = audienceFilters
            self.joinKeys = joinKeys
            self.query = query
        }
    }
}
