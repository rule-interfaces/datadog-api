public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonthlyCostAttributionResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.MonthlyCostAttributionBody]?
        public var meta: Datadog.MonthlyCostAttributionMeta?

        public init(data: [Datadog.MonthlyCostAttributionBody]? = nil, meta: Datadog.MonthlyCostAttributionMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
