public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct ProductCatalogSKUDataAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var allotments: [Datadog.ProductCatalogSKUAllotment]
        public var billingDimension: String
        public var currency: String
        public var defaultOnDemandOption: Datadog.ProductCatalogSKUDataAttributesResponse.DefaultOnDemandOption
        public var numberOfUnitsIncludedInPrice: Int64
        public var pricingType: Datadog.ProductCatalogSKUDataAttributesResponse.PricingType
        public var skuName: String
        public var billingUnits: String?
        public var onDemandListPrice: String?
        public var onDemandTiered: Datadog.ProductCatalogSKUTieredPricing?

        public init(
            allotments: [Datadog.ProductCatalogSKUAllotment],
            billingDimension: String,
            currency: String,
            defaultOnDemandOption: Datadog.ProductCatalogSKUDataAttributesResponse.DefaultOnDemandOption,
            numberOfUnitsIncludedInPrice: Int64,
            pricingType: Datadog.ProductCatalogSKUDataAttributesResponse.PricingType,
            skuName: String,
            billingUnits: String? = nil,
            onDemandListPrice: String? = nil,
            onDemandTiered: Datadog.ProductCatalogSKUTieredPricing? = nil
        ) {
            self.allotments = allotments
            self.billingDimension = billingDimension
            self.currency = currency
            self.defaultOnDemandOption = defaultOnDemandOption
            self.numberOfUnitsIncludedInPrice = numberOfUnitsIncludedInPrice
            self.pricingType = pricingType
            self.skuName = skuName
            self.billingUnits = billingUnits
            self.onDemandListPrice = onDemandListPrice
            self.onDemandTiered = onDemandTiered
        }
    }
}

extension Datadog.ProductCatalogSKUDataAttributesResponse.DefaultOnDemandOption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hourly": .hourly
            case "monthly": .monthly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hourly: "hourly"
        case .monthly: "monthly"
        case .other(let value): value
        }
    }
}

extension Datadog.ProductCatalogSKUDataAttributesResponse.PricingType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "usage": .usage
            case "percent": .percent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .usage: "usage"
        case .percent: "percent"
        case .other(let value): value
        }
    }
}

extension Datadog.ProductCatalogSKUDataAttributesResponse {
    public enum DefaultOnDemandOption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hourly
        case monthly
        case other(String)
    }
}

extension Datadog.ProductCatalogSKUDataAttributesResponse {
    public enum PricingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usage
        case percent
        case other(String)
    }
}
