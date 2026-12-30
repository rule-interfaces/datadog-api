public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsAudienceFilters: Hashable, Sendable, JSON.Coded {
        public var accounts: [Datadog.ProductAnalyticsAudienceAccountSubquery]?
        public var formula: String?
        public var segments: [Datadog.ProductAnalyticsAudienceSegmentSubquery]?
        public var users: [Datadog.ProductAnalyticsAudienceUserSubquery]?

        public init(
            accounts: [Datadog.ProductAnalyticsAudienceAccountSubquery]? = nil,
            formula: String? = nil,
            segments: [Datadog.ProductAnalyticsAudienceSegmentSubquery]? = nil,
            users: [Datadog.ProductAnalyticsAudienceUserSubquery]? = nil
        ) {
            self.accounts = accounts
            self.formula = formula
            self.segments = segments
            self.users = users
        }
    }
}
