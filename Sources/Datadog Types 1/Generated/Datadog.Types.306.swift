public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelPricingCatalogRequestSource: Hashable, Sendable, JSON.Coded {
        public var providerId: String
        public let type: Datadog.AiGatewayModelPricingCatalogRequestSource.TypeValue

        public init(providerId: String) {
            self.providerId = providerId
            self.type = .catalog
        }

        private init(providerId: String, type: Datadog.AiGatewayModelPricingCatalogRequestSource.TypeValue) {
            self.providerId = providerId
            self.type = type
        }
    }
}

extension Datadog.AiGatewayModelPricingCatalogRequestSource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayModelPricingCatalogRequestSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case catalog
    }
}
