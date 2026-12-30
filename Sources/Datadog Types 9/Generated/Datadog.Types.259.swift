public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelPricingTier: Hashable, Sendable, JSON.Coded {
        public var rates: Datadog.AiGatewayModelPricingRates
        public var contextMinTokens: Int64?
        public var serviceTier: String?

        public init(rates: Datadog.AiGatewayModelPricingRates, contextMinTokens: Int64? = nil, serviceTier: String? = nil) {
            self.rates = rates
            self.contextMinTokens = contextMinTokens
            self.serviceTier = serviceTier
        }
    }
}
