public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelPricingConfig: Hashable, Sendable, JSON.Coded {
        public var source: Datadog.AiGatewayModelPricingSource
        public var version: Int64
        public var overrides: Datadog.AiGatewayModelPricingRates?
        public var rates: Datadog.AiGatewayModelPricingRates?
        public var tiers: [Datadog.AiGatewayModelPricingTier]?

        public init(
            source: Datadog.AiGatewayModelPricingSource,
            version: Int64,
            overrides: Datadog.AiGatewayModelPricingRates? = nil,
            rates: Datadog.AiGatewayModelPricingRates? = nil,
            tiers: [Datadog.AiGatewayModelPricingTier]? = nil
        ) {
            self.source = source
            self.version = version
            self.overrides = overrides
            self.rates = rates
            self.tiers = tiers
        }
    }
}
