public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelPricingAttributes: Hashable, Sendable, JSON.Coded {
        public var authoritative: Bool?
        public var automaticPricing: Datadog.AiGatewayModelAutomaticPricing?
        public var blocksBudgetedRequests: Bool?
        public var costMultiplier: Double?
        public var durationPriced: Bool?
        public var effectiveSource: Datadog.AiGatewayModelPricingAttributes.EffectiveSource?
        public var pricingConfig: Datadog.AiGatewayModelPricingConfig?
        public var status: Datadog.AiGatewayModelPricingAttributes.Status?
        public var unpricedDescription: String?
        public var unpricedReason: String?

        public init(
            authoritative: Bool? = nil,
            automaticPricing: Datadog.AiGatewayModelAutomaticPricing? = nil,
            blocksBudgetedRequests: Bool? = nil,
            costMultiplier: Double? = nil,
            durationPriced: Bool? = nil,
            effectiveSource: Datadog.AiGatewayModelPricingAttributes.EffectiveSource? = nil,
            pricingConfig: Datadog.AiGatewayModelPricingConfig? = nil,
            status: Datadog.AiGatewayModelPricingAttributes.Status? = nil,
            unpricedDescription: String? = nil,
            unpricedReason: String? = nil
        ) {
            self.authoritative = authoritative
            self.automaticPricing = automaticPricing
            self.blocksBudgetedRequests = blocksBudgetedRequests
            self.costMultiplier = costMultiplier
            self.durationPriced = durationPriced
            self.effectiveSource = effectiveSource
            self.pricingConfig = pricingConfig
            self.status = status
            self.unpricedDescription = unpricedDescription
            self.unpricedReason = unpricedReason
        }
    }
}

extension Datadog.AiGatewayModelPricingAttributes.EffectiveSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "catalog_auto": .catalogAuto
            case "model_override": .modelOverride
            case "models_dev": .modelsDev
            case "unpriced": .unpriced
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .catalogAuto: "catalog_auto"
        case .modelOverride: "model_override"
        case .modelsDev: "models_dev"
        case .unpriced: "unpriced"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayModelPricingAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "priced": .priced
            case "unpriced": .unpriced
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .priced: "priced"
        case .unpriced: "unpriced"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayModelPricingAttributes {
    public enum EffectiveSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case catalogAuto
        case modelOverride
        case modelsDev
        case unpriced
        case unknown
        case other(String)
    }
}

extension Datadog.AiGatewayModelPricingAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case priced
        case unpriced
        case other(String)
    }
}
