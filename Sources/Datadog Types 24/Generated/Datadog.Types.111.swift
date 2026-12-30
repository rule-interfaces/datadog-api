public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelPricingRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayModelPricingRequestAttributes
        public var id: String
        public let type: Datadog.AiGatewayModelPricingRequestData.TypeValue

        public init(attributes: Datadog.AiGatewayModelPricingRequestAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .modelPricing
        }

        private init(attributes: Datadog.AiGatewayModelPricingRequestAttributes, id: String, type: Datadog.AiGatewayModelPricingRequestData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AiGatewayModelPricingRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayModelPricingRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case modelPricing = "model-pricing"
    }
}
