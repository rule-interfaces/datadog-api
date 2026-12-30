public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelPricingRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var pricingConfig: Datadog.AiGatewayModelPricingRequestConfig

        public init(pricingConfig: Datadog.AiGatewayModelPricingRequestConfig) {
            self.pricingConfig = pricingConfig
        }
    }
}
