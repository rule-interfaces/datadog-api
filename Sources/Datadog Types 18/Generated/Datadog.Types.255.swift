public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsRetentionFilters: Hashable, Sendable, JSON.Coded {
        public var audienceFilters: Datadog.ProductAnalyticsAudienceFilters?
        public var stringFilter: String?

        public init(audienceFilters: Datadog.ProductAnalyticsAudienceFilters? = nil, stringFilter: String? = nil) {
            self.audienceFilters = audienceFilters
            self.stringFilter = stringFilter
        }
    }
}
