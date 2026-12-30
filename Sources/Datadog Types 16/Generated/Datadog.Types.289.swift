public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelPricingCustomRequestConfig: Hashable, Sendable, JSON.Coded {
        public var rates: Datadog.AiGatewayModelPricingRequiredRates
        public var source: Datadog.AiGatewayModelPricingCustomRequestSource
        public var version: Int64
        public var tiers: [Datadog.AiGatewayModelPricingTier]?

        public init(rates: Datadog.AiGatewayModelPricingRequiredRates, source: Datadog.AiGatewayModelPricingCustomRequestSource, version: Int64, tiers: [Datadog.AiGatewayModelPricingTier]? = nil) {
            self.rates = rates
            self.source = source
            self.version = version
            self.tiers = tiers
        }
    }
}
