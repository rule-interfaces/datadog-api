public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductCatalogSKUAllotment: Hashable, Sendable, JSON.Coded {
        public var childSkuCode: String
        public var hourlyQuantity: Double
        public var monthlyQuantity: Int64
        public var parentSkuCode: String

        public init(childSkuCode: String, hourlyQuantity: Double, monthlyQuantity: Int64, parentSkuCode: String) {
            self.childSkuCode = childSkuCode
            self.hourlyQuantity = hourlyQuantity
            self.monthlyQuantity = monthlyQuantity
            self.parentSkuCode = parentSkuCode
        }
    }
}
