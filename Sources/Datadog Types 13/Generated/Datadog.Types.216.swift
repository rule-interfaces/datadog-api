public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductCatalogSKUTieredPricing: Hashable, Sendable, JSON.Coded {
        public var tiers: [Datadog.ProductCatalogSKUPricingTier]

        public init(tiers: [Datadog.ProductCatalogSKUPricingTier]) {
            self.tiers = tiers
        }
    }
}
