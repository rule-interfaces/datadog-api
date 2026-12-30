public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelPricingRates: Hashable, Sendable, JSON.Coded {
        public var cacheReadCostPerMtok: Double?
        public var cacheWriteCostPerMtok: Double?
        public var nonCachedInputCostPerMtok: Double?
        public var outputCostPerMtok: Double?

        public init(cacheReadCostPerMtok: Double? = nil, cacheWriteCostPerMtok: Double? = nil, nonCachedInputCostPerMtok: Double? = nil, outputCostPerMtok: Double? = nil) {
            self.cacheReadCostPerMtok = cacheReadCostPerMtok
            self.cacheWriteCostPerMtok = cacheWriteCostPerMtok
            self.nonCachedInputCostPerMtok = nonCachedInputCostPerMtok
            self.outputCostPerMtok = outputCostPerMtok
        }
    }
}
