public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelPricingCatalogRequestConfig: Hashable, Sendable, JSON.Coded {
        public var source: Datadog.AiGatewayModelPricingCatalogRequestSource
        public var version: Int64
        public var overrides: Datadog.AiGatewayModelPricingRates?

        public init(source: Datadog.AiGatewayModelPricingCatalogRequestSource, version: Int64, overrides: Datadog.AiGatewayModelPricingRates? = nil) {
            self.source = source
            self.version = version
            self.overrides = overrides
        }
    }
}
