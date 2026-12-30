public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsJourneyTimeseriesResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ProductAnalyticsJourneyTimeseriesResponseData

        public init(data: Datadog.ProductAnalyticsJourneyTimeseriesResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsRetentionGridResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ProductAnalyticsRetentionGridResponseData

        public init(data: Datadog.ProductAnalyticsRetentionGridResponseData) {
            self.data = data
        }
    }
}
