public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetentionFilters: Hashable, Sendable, JSON.Coded {
        public var audienceFilters: Datadog.V1ProductAnalyticsAudienceFilters?
        public var stringFilter: String?

        public init(audienceFilters: Datadog.V1ProductAnalyticsAudienceFilters? = nil, stringFilter: String? = nil) {
            self.audienceFilters = audienceFilters
            self.stringFilter = stringFilter
        }
    }
}
