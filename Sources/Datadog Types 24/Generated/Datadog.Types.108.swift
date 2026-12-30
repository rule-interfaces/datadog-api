public import Datadog_Types_1
public import Datadog_Types_23
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsScalarResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ProductAnalyticsScalarResponseData?
        public var meta: Datadog.ProductAnalyticsResponseMeta?

        public init(data: Datadog.ProductAnalyticsScalarResponseData? = nil, meta: Datadog.ProductAnalyticsResponseMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
