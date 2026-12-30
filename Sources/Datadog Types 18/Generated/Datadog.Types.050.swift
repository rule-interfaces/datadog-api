public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsJourneyListResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ProductAnalyticsJourneyListResponseData

        public init(data: Datadog.ProductAnalyticsJourneyListResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsRetentionListResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ProductAnalyticsRetentionListResponseData

        public init(data: Datadog.ProductAnalyticsRetentionListResponseData) {
            self.data = data
        }
    }
}
