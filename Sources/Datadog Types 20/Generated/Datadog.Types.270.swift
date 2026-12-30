public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_9
public import JSON

extension Datadog {
    public enum AiGatewayModelPricingRequestConfig: Hashable, Sendable, JSON.Coded {
        indirect case aiGatewayModelPricingCustomRequestConfig(Datadog.AiGatewayModelPricingCustomRequestConfig)
        indirect case aiGatewayModelPricingCatalogRequestConfig(Datadog.AiGatewayModelPricingCatalogRequestConfig)
        case other(JSON)
    }
}

extension Datadog.AiGatewayModelPricingRequestConfig {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["version", "source", "rates"]) {
                    return .aiGatewayModelPricingCustomRequestConfig(try Datadog.AiGatewayModelPricingCustomRequestConfig.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["version", "source"]) {
                    return .aiGatewayModelPricingCatalogRequestConfig(try Datadog.AiGatewayModelPricingCatalogRequestConfig.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .aiGatewayModelPricingCustomRequestConfig(let value): try Datadog.AiGatewayModelPricingCustomRequestConfig.coder.json(value)
                case .aiGatewayModelPricingCatalogRequestConfig(let value): try Datadog.AiGatewayModelPricingCatalogRequestConfig.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
