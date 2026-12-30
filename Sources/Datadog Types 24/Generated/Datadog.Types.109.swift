public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsJourneyFunnelResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ProductAnalyticsJourneyFunnelResponseData

        public init(data: Datadog.ProductAnalyticsJourneyFunnelResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsJourneyScalarResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ProductAnalyticsJourneyScalarResponseData

        public init(data: Datadog.ProductAnalyticsJourneyScalarResponseData) {
            self.data = data
        }
    }
}
