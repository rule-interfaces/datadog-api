public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelAutomaticPricingModeTrigger: Hashable, Sendable, JSON.Coded {
        public var mode: String
        public var body: [Datadog.AiGatewayModelAutomaticPricingFieldMatch]?
        public var headers: [Datadog.AiGatewayModelAutomaticPricingFieldMatch]?

        public init(mode: String, body: [Datadog.AiGatewayModelAutomaticPricingFieldMatch]? = nil, headers: [Datadog.AiGatewayModelAutomaticPricingFieldMatch]? = nil) {
            self.mode = mode
            self.body = body
            self.headers = headers
        }
    }
}
