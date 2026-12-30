public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsJourneyAudienceFilters: Hashable, Sendable, JSON.Coded {
        public var accounts: [Datadog.ProductAnalyticsJourneyAudienceAccountQuery]?
        public var formula: String?
        public var segments: [Datadog.ProductAnalyticsJourneyAudienceSegmentQuery]?
        public var users: [Datadog.ProductAnalyticsJourneyAudienceUserQuery]?

        public init(
            accounts: [Datadog.ProductAnalyticsJourneyAudienceAccountQuery]? = nil,
            formula: String? = nil,
            segments: [Datadog.ProductAnalyticsJourneyAudienceSegmentQuery]? = nil,
            users: [Datadog.ProductAnalyticsJourneyAudienceUserQuery]? = nil
        ) {
            self.accounts = accounts
            self.formula = formula
            self.segments = segments
            self.users = users
        }
    }
}
