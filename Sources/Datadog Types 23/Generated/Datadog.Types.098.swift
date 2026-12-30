public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_21
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FacetInfoResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FacetInfoResponseData?

        public init(data: Datadog.FacetInfoResponseData? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsTimeseriesResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ProductAnalyticsTimeseriesResponseData?
        public var meta: Datadog.ProductAnalyticsResponseMeta?

        public init(data: Datadog.ProductAnalyticsTimeseriesResponseData? = nil, meta: Datadog.ProductAnalyticsResponseMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
