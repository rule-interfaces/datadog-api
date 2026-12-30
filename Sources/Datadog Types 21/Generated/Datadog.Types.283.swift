public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsJourneySearchFilters: Hashable, Sendable, JSON.Coded {
        public var audienceFilters: Datadog.ProductAnalyticsJourneyAudienceFilters?
        public var graphFilters: [Datadog.ProductAnalyticsJourneySearchGraphFilter]?
        public var stringFilter: String?

        public init(audienceFilters: Datadog.ProductAnalyticsJourneyAudienceFilters? = nil, graphFilters: [Datadog.ProductAnalyticsJourneySearchGraphFilter]? = nil, stringFilter: String? = nil) {
            self.audienceFilters = audienceFilters
            self.graphFilters = graphFilters
            self.stringFilter = stringFilter
        }
    }
}
