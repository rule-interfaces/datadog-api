public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct ProductCatalogSKUPricingTier: Hashable, Sendable, JSON.Coded {
        public var minUsageQuantity: Int64
        public var price: String
        public var pricingUnitType: Datadog.ProductCatalogSKUPricingTier.PricingUnitType
        public var maxUsageQuantity: Int64?

        public init(minUsageQuantity: Int64, price: String, pricingUnitType: Datadog.ProductCatalogSKUPricingTier.PricingUnitType, maxUsageQuantity: Int64? = nil) {
            self.minUsageQuantity = minUsageQuantity
            self.price = price
            self.pricingUnitType = pricingUnitType
            self.maxUsageQuantity = maxUsageQuantity
        }
    }
}

extension Datadog.ProductCatalogSKUPricingTier.PricingUnitType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "unit": .unit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .unit: "unit"
        case .other(let value): value
        }
    }
}

extension Datadog.ProductCatalogSKUPricingTier {
    public enum PricingUnitType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case unit
        case other(String)
    }
}
