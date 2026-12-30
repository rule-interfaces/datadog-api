public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelPricingSource: Hashable, Sendable, JSON.Coded {
        public var type: Datadog.AiGatewayModelPricingSource.TypeValue
        public var providerId: String?

        public init(type: Datadog.AiGatewayModelPricingSource.TypeValue, providerId: String? = nil) {
            self.type = type
            self.providerId = providerId
        }
    }
}

extension Datadog.AiGatewayModelPricingSource.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "catalog": .catalog
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .catalog: "catalog"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayModelPricingSource {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case catalog
        case custom
        case other(String)
    }
}
