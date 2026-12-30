public import Datadog_Types_1
public import Datadog_Types_21
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsSankeyResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ProductAnalyticsSankeyResponseData
        public var meta: Datadog.ProductAnalyticsSankeyResponseMeta?

        public init(data: Datadog.ProductAnalyticsSankeyResponseData, meta: Datadog.ProductAnalyticsSankeyResponseMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
