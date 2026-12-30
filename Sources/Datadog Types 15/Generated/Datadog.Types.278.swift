public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1ProductAnalyticsAudienceFilters: Hashable, Sendable, JSON.Coded {
        public var accounts: [Datadog.V1ProductAnalyticsAudienceAccountSubquery]?
        public var filterCondition: String?
        public var segments: [Datadog.V1ProductAnalyticsAudienceSegmentSubquery]?
        public var users: [Datadog.V1ProductAnalyticsAudienceUserSubquery]?

        public init(
            accounts: [Datadog.V1ProductAnalyticsAudienceAccountSubquery]? = nil,
            filterCondition: String? = nil,
            segments: [Datadog.V1ProductAnalyticsAudienceSegmentSubquery]? = nil,
            users: [Datadog.V1ProductAnalyticsAudienceUserSubquery]? = nil
        ) {
            self.accounts = accounts
            self.filterCondition = filterCondition
            self.segments = segments
            self.users = users
        }
    }
}
