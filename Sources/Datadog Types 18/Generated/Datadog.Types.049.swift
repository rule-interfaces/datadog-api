public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.QueryResponseData?

        public init(data: Datadog.QueryResponseData? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsAnalyticsListResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ProductAnalyticsAnalyticsListResponseData
        public var meta: Datadog.ProductAnalyticsResponseMeta?

        public init(data: Datadog.ProductAnalyticsAnalyticsListResponseData, meta: Datadog.ProductAnalyticsResponseMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
