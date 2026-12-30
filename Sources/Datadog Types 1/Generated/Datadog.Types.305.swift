public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelPricingCustomRequestSource: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.AiGatewayModelPricingCustomRequestSource.TypeValue

        public init() {
            self.type = .custom
        }

        private init(type: Datadog.AiGatewayModelPricingCustomRequestSource.TypeValue) {
            self.type = type
        }
    }
}

extension Datadog.AiGatewayModelPricingCustomRequestSource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayModelPricingCustomRequestSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}
