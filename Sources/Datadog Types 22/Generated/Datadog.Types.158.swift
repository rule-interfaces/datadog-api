public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelPricingResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayModelPricingAttributes
        public var id: String
        public let type: Datadog.AiGatewayModelPricingResponseData.TypeValue

        public init(attributes: Datadog.AiGatewayModelPricingAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .modelPricing
        }

        private init(attributes: Datadog.AiGatewayModelPricingAttributes, id: String, type: Datadog.AiGatewayModelPricingResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AiGatewayModelPricingResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayModelPricingResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case modelPricing = "model-pricing"
    }
}
